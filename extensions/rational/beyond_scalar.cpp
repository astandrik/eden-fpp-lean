// SPDX-License-Identifier: Apache-2.0
// Scalar audit of four to six overlapping windows. Adapted from
// cascade_scalar.cpp (PR 419 three-window check) by @astandrik.
// No proposal code, floating-point arithmetic, or stored index maps.
// clang++ -O3 -std=c++17 beyond_scalar.cpp -o beyond_scalar
// ./beyond_scalar RATE D9 [D10 [D11]] tables.bin    (RATE / 10^7)
// Depths are 13, 8, 5, then {3,4}, optionally {2,3}, optionally 2.
// Input is little-endian int64. Each full grid pair gW,fW is written
// in increasing order of width W=6,...,9/10/11, last coordinate fastest.
#include <algorithm>
#include <array>
#include <charconv>
#include <climits>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

namespace {
using I = std::int64_t;
using Z = __int128;
using Table = std::vector<I>;
constexpr I S = 10'000'000'000, DEN = 10'000'000, Q = 59, P = 100;
constexpr I residual_limit = 10'000*S, missing = -10'000'000'000'000'000;
static_assert(INT_MAX >= 2147483647);
static_assert(CHAR_BIT == 8 && sizeof(I) == 8 && sizeof(Z) == 16);

void require(bool ok, const char* message) {
    if (!ok) throw std::runtime_error(message);
}

constexpr I power(I base, int n) {
    I out = 1;
    for (int j = 0; j < n; ++j) out *= base;
    return out;
}

// Mathematical floor and ceiling, including negative numerators, b > 0.
constexpr I down(I a, I b) { return a / b - (a % b < 0); }
constexpr I up(I a, I b) { return a / b + (a % b > 0); }
static_assert(down(-59, 100) == -1 && up(-59, 100) == 0 &&
              up(-200, 100) == -2 && up(1, 2) == 1 &&
              down(-177,100) == -2 && up(-3,2) == -1);

std::string number(Z x) {
    bool negative = x < 0;
    std::string s;
    do {
        int digit = int(x % 10);
        s.push_back(char('0' + (digit < 0 ? -digit : digit)));
    } while ((x /= 10) != 0);
    if (negative) s.push_back('-');
    std::reverse(s.begin(), s.end());
    return s;
}

int parameter(std::string_view text, int lo, int hi) {
    int value = 0;
    auto parsed = std::from_chars(text.data(), text.data() + text.size(), value);
    require(parsed.ec == std::errc{} && parsed.ptr == text.data() + text.size() &&
            lo <= value && value <= hi, "invalid RATE or depth");
    return value;
}

constexpr I decode(const unsigned char* p) {
    std::uint64_t bits = 0;
    for (int k = 7; k >= 0; --k) bits = 256 * bits + p[k];
    return (bits >> 63) ? -1 - I(~bits) : I(bits);
}
constexpr unsigned char test_negative[8] = {254,255,255,255,255,255,255,255};
static_assert(decode(test_negative) == -2);

Table load(std::ifstream& in, int n, I lo, I hi, const std::string& name) {
    Table a(n);
    std::array<unsigned char, 8192 * 8> bytes;
    for (int i = 0; i < n; ) {
        int count = std::min(n - i, 8192);
        in.read(reinterpret_cast<char*>(bytes.data()), 8 * count);
        require(bool(in), "short read or I/O error");
        for (int k = 0; k < count; ++k, ++i) {
            I x = decode(bytes.data() + 8 * k);
            if (x < lo || x > hi)
                throw std::runtime_error(name + " outside range at " +
                                         std::to_string(i));
            a[i] = x;
        }
    }
    return a;
}

template<int W> struct Grid {
    using Word = std::array<int, W>;
    int d, b, size;
    constexpr explicit Grid(int depth) : d(depth), b(d+1), size(int(power(b,W))) {}
    constexpr Word word(int id) const {
        Word x{};
        for (int j = W-1; j >= 0; --j, id /= b) x[j] = id % b;
        return x;
    }
    constexpr int index(const Word& x) const {
        int id = 0;
        for (int a : x) id = b * id + a;
        return id;
    }
    constexpr bool valid(const Word& x) const {
        for (int a : x) if (!a) return true;
        return false;
    }
    constexpr Word reflect(const Word& x) const {
        Word y{};
        for (int j = 0; j < W; ++j) y[j] = x[W-1-j];
        return y;
    }
    // A move into row j, to a height m levels above the old maximum.
    constexpr Word raise(Word x, int j, int m) const {
        for (int& a : x) a = std::min(d, a + m);
        x[j] = 0;
        return x;
    }
    // Read the right window in reverse, with its own maximum m levels higher.
    constexpr Word right(const Word& x, int outside, int m) const {
        Word y{};
        y[0] = outside;
        for (int j = 1; j < W; ++j) y[j] = std::min(d, x[W-j] + m);
        return y;
    }
    constexpr int group(const Word& x, int t, int m, int cut) const {
        int id = 0;
        for (int a : x) id = (cut+1)*id + std::min(cut, a+m);
        return (cut+1)*id + std::min(t, cut);
    }
};

struct Maximum {
    I upper = missing, count = 0;
    int id = -1, step = -1;
    void record(I u, int i, int t) {
        ++count;
        if (u > upper) {
            upper = u;
            id = i;
            step = t;
        }
    }
    void print(const char* label) const {
        std::cout << label << " count " << count << " worst " << upper
                  << " word " << id << " step " << step << '\n';
    }
};

// q^k H_L + (1-q^k) H_inf - 2 k q^(L+k) g(x) is bounded by
// max(H_L, H_inf + 2 h q^(L+1)/(1-q)), h=max(0,-min g).
// The scaled upper endpoint is T + 2 h Q^(L+1)/P^L for T=(P-Q)H_inf.
// Keep this as whole + remainder/base. The cleared numerator can exceed
// 128 bits at L=16, but every intermediate below is less than 2*100^16.
struct ScaledTail {
    I whole;
    Z remainder, base;
    constexpr I ceiling() const { return whole + (remainder != 0); }
    std::string numerator() const {
        // base is a power of ten. Concatenation avoids overflowing whole*base.
        bool negative = whole < 0;
        Z a = negative ? -Z(whole) : Z(whole), b = remainder;
        if (negative && b) { --a; b = base-b; }
        auto digits = number(a) + number(base+b).substr(1);
        auto first = digits.find_first_not_of('0');
        if (first == std::string::npos) return "0";
        return (negative ? "-" : "") + digits.substr(first);
    }
};

constexpr ScaledTail scaled_tail(I t, I h, int limit) {
    I whole = 2*h*Q;
    Z remainder = 0, base = 1;
    for (int j=0; j<limit; ++j) {
        I product = Q*whole;
        Z carry = (product%P)*base + Q*remainder;
        base *= P;
        whole = product/P + I(carry/base);
        remainder = carry%base;
    }
    return {t+whole,remainder,base};
}

static_assert(scaled_tail(0,1,8).ceiling() == 2);
static_assert(scaled_tail(-2,1,8).ceiling() == 0);
static_assert(scaled_tail(0,S/2,16).ceiling() == 127199147);
static_assert(scaled_tail(-1,0,13).ceiling() == -1);

template<int W>
void reflect_residual(Table& r, int d) {
    Grid<W> grid(d);
    require(r.size() == std::size_t(grid.size), "residual length");
    I count = 0, positive = 0, smallest = -missing, largest = missing;
    for (int i = 0; i < grid.size; ++i) {
        auto x = grid.word(i);
        if (!grid.valid(x)) {
            require(r[i] == missing, "residual on unnormalized word");
            continue;
        }
        int j = grid.index(grid.reflect(x));
        I v = std::max(r[i],r[j]);
        require(-residual_limit <= v && v <= residual_limit,
                "missing or excessive residual");
        r[i] = r[j] = v;
        smallest = std::min(smallest,v);
        largest = std::max(largest,v);
        positive += v > 0;
        ++count;
    }
    require(count == grid.size - power(d,W), "residual count");
    std::cout << "R" << W << " valid " << count << " positive " << positive
              << " min " << smallest << " max " << largest << std::endl;
}

struct Result {
    I minimum, pairs;
    Table next;
};

template<int W>
Result audit(std::ifstream& in, I rate, int d, int cut, const Table& residual) {
    constexpr bool signed_table = W > 6;
    static_assert(6 <= W && W <= 11);
    const bool final = cut == 0;
    require((W==6 && d==13 && cut==8) || (W==7 && d==8 && cut==5) ||
            (W==8 && d==5 && (cut==3 || cut==4)) ||
            (W==9 && (d==3 || d==4) && (final || cut==2 || cut==3)) ||
            (W==10 && (d==2 || d==3) && (final || cut==2)) ||
            (W==11 && d==2 && final), "invalid cascade depths");
    // All full grids fit 32-bit ranks. W=6 uses the largest grid, 14^6.
    require(power(d+1,W) <= INT_MAX && power(cut+1,W+1) <= INT_MAX, "rank limit");
    Grid<W> grid(d);
    const int n = grid.size;
    require(residual.size() == (signed_table ? std::size_t(n) : 0), "wrong input envelope");
    const Table g = load(in,n,signed_table ? -S/2 : 0,signed_table ? S : 16*S,
                         "g"+std::to_string(W));
    // Verify transfers before replacing their storage with internal costs.
    Table internal = load(in,n,-64*S,64*S,"f"+std::to_string(W));
    I minimum = 17*S, maximum = -S, valid = 0;
    for (int i = 0; i < n; ++i) {
        auto x = grid.word(i);
        if (!grid.valid(x)) {
            if constexpr (!signed_table) require(g[i] == 0, "g6 outside support");
            else require(residual[i] == missing, "excess residual support");
            continue;
        }
        int j = grid.index(grid.reflect(x));
        require(g[i] == g[j] && internal[i] == -internal[j], "reflection mismatch");
        if constexpr (signed_table)
            require(residual[i] == residual[j] && -residual_limit <= residual[i] &&
                    residual[i] <= residual_limit, "invalid signed forcing");
        else
            require(g[i] > S/5, "g6 too small");
        minimum = std::min(minimum,g[i]);
        maximum = std::max(maximum,g[i]);
        ++valid;
    }
    require(valid == n - power(d,W), "word count");

    // |rate*g| < 3.2e18. At most 11 east, 10*13 internal and 2*13
    // weighted external moves cost <=30S each. Transfer and killing
    // together cost <=96S. At most 5000S is added by one residual half.
    // Thus |cost| < 1.2e14. Also |lower| <= 16S, so |z| < 1.2e14 by
    // induction, |Q*z| < 7.1e15, and |(P-Q)*internal + 2P*g| < 5e15.
    I vertical = 0;
    for (int i = 0; i < n; ++i) {
        auto x = grid.word(i);
        if (!grid.valid(x)) continue;
        const I v = g[i];
        I u = internal[i] - down(rate*v,DEN);
        if constexpr (signed_table) u += up(residual[i],2);
        for (int j = 0; j < W; ++j) {
            if (x[j] == 0) {
                I dest = g[grid.index(grid.raise(x,j,1))];
                u += up(P*dest,Q) - v;
            } else {
                auto y = x;
                --y[j];
                I change = g[grid.index(y)] - v;
                u += x[j] == d ? std::max<I>(0,change) : change;
            }
            for (int k : {j-1,j+1}) {
                if (k < 0 || k >= W) continue;
                auto y = x;
                for (int a = x[k]; a < x[j]; ++a) {
                    y[j] = a;
                    u += g[grid.index(y)] - v;
                    ++vertical;
                }
            }
        }
        internal[i] = u;
    }
    auto vertical_count = [](I base) {
        return (W-1)*power(base,W-2)*base*(base*base-1)/3;
    };
    require(vertical == vertical_count(d+1)-vertical_count(d), "vertical count");
    std::cout << "width " << W << " depth " << d << " words " << valid
              << " minimum " << minimum << " maximum " << maximum
              << " vertical " << vertical << '\n';

    auto cost = [&](int id, int t) {
        I u = internal[id];
        int last = id % grid.b;
        for (int a = t; a < last; ++a) u += 2*(g[id-last+a]-g[id]);
        return u;
    };
    // From width eight onwards continue ten gaps past saturation,
    // including the intermediate levels. Use this same L in the tail.
    const int limit = W >= 8 ? d+10 : d;
    Table next(final ? 0 : power(cut+1,W+1),missing);
    Maximum equal, unequal;
    for (int i = 0; i < n; ++i) {
        auto x = grid.word(i);
        if (!grid.valid(x)) continue;
        for (int t = 0; t <= d; ++t) {
            auto y = grid.right(x,t,0);
            if (!grid.valid(y)) continue;
            I v = cost(i,t)+cost(grid.index(y),x[0]);
            equal.record(v,i,t);
            if (!final) {
                I& r = next[grid.group(x,t,0,cut)];
                r = std::max(r,v);
            }
        }
        I z = cost(i,0), lower = g[i];
        for (int m = 1; m <= limit; ++m) {
            auto y = grid.right(x,0,m);
            I high = cost(grid.index(y),std::min(d,x[0]+m));
            I dest = g[grid.index(grid.raise(x,W-1,m))];
            // lower <= q^m g[i] for either sign. Every z is an upper bound.
            lower = down(Q*lower,P);
            z = up(Q*z,P) + 2*(dest-lower);
            I v = z + high;
            unequal.record(v,i,m);
            if (!final) {
                I& r = next[grid.group(x,0,m,cut)];
                r = std::max(r,v);
            }
        }
    }
    require(equal.count == power(d+1,W+1)-2*(d+1)*power(d,W)+power(d,W+1),
            "equal pair count");
    require(unequal.count == valid*limit, "unequal pair count");
    equal.print("equal maxima");
    unequal.print("unequal maxima");
    const int tip = int(power(d+1,W-1))-1;
    const I t = (P-Q)*internal[tip]+2*P*g[tip];
    const I h = std::max<I>(0,-minimum);
    const auto tail = scaled_tail(t,h,limit);
    const I raised = up(tail.ceiling(),P-Q);
    std::cout << "scaled tail " << t << " limit " << limit
              << " negative allowance " << h << " corrected ceiling " << raised << '\n';
    if (!final) {
        // At gaps >= limit the next word is (cut,...,cut,0) up to reflection.
        I& peak = next[power(cut+1,W+1)-(cut+1)];
        peak = std::max(peak,raised);
        reflect_residual<W+1>(next,cut);
    } else {
        std::cout << "signed tail test " << tail.numerator() << std::endl;
        require(equal.upper <= 0 && unequal.upper <= 0 && tail.ceiling() <= 0,
                "rounded final inequality failed");
    }
    // Positivity uses full-grid minima on signed levels, even off support.
    return {signed_table ? std::min<I>(0,*std::min_element(g.begin(),g.end())) : minimum,
            equal.count + unequal.count, std::move(next)};
}

// Enclose the first 32 positive terms of 2 atanh(41/159), scaled by 10^29.
// The omitted tail is below 4*(41/159)^65 by the geometric series.
constexpr I endpoint(I rate, bool upper) {
    constexpr Z factor = 1'000'000'000'000;
    constexpr Z unit = Z(DEN)*S*factor;
    auto div = [upper](Z a, Z b) { return (a + (upper ? b-1 : 0))/b; };
    Z x = div(unit*(P-Q),P+Q), total = 0;
    for (int j = 1; j <= 63; j += 2) {
        total += div(2*x,j);
        x = div(x*(P-Q)*(P-Q),(P+Q)*(P+Q));
    }
    return I((total + (upper ? 4*x : 0))/(factor*rate));
}
// The trailing zero marks the terminal audit. Each positive lower
// coefficient is halved when distributing it to the two extensions.
// The next signed minimum is nonpositive, so positivity of the final
// weighted sum implies positivity at every earlier split as well.
using Depths = std::array<int,7>;
struct Totals {
    I margin = 0, pairs = 0;
    Table residual;
};
template<int W>
void level(std::ifstream& in, I rate, const Depths& depths, Totals& totals) {
    const int cut = depths[W-5];
    Result r = audit<W>(in,rate,depths[W-6],cut,totals.residual);
    totals.margin += power(2,W-6)*r.minimum;
    totals.pairs += r.pairs;
    totals.residual = std::move(r.next);
    if constexpr (W < 11) {
        if (cut) level<W+1>(in,rate,depths,totals);
    }
}
} // namespace

int main(int argc, char** argv) try {
    require(argc >= 4 && argc <= 6, "usage: beyond_scalar RATE D9 [D10 [D11]] tables.bin");
    const int rate = parameter(argv[1],1,2*DEN-1);
    Depths depths{13,8,5,parameter(argv[2],3,4),0,0,0};
    if (argc >= 5) depths[4] = parameter(argv[3],2,3);
    if (argc == 6) depths[5] = parameter(argv[4],2,2);
    const int levels = argc;
    I bytes = 0;
    for (int j = 0; j < levels; ++j) {
        require(depths[j] >= depths[j+1] && depths[j] > 0, "depths must not increase");
        bytes += 16*power(depths[j]+1,j+6);
    }
    std::ifstream in(argv[argc-1],std::ios::binary | std::ios::ate);
    require(bool(in), "cannot open certificate");
    require(in.tellg() == std::streamoff(bytes), "wrong certificate size");
    in.seekg(0);
    std::cout << "rate " << rate << "/" << DEN;
    for (int j = 0; j < levels; ++j)
        std::cout << " D" << j+6 << " " << depths[j];
    std::cout << " bytes " << bytes << std::endl;
    Totals totals;
    level<6>(in,rate,depths,totals);
    require(totals.residual.empty(), "missing terminal level");
    require(in.peek() == std::ifstream::traits_type::eof() && !in.bad(), "trailing data");
    std::cout << "finite pairs " << totals.pairs << '\n'
              << "positivity margin times " << power(2,levels-1)
              << " " << totals.margin << std::endl;
    require(totals.margin > 0, "no positivity margin");
    const I lower = endpoint(rate,false), upper = endpoint(rate,true);
    std::cout << "theta/c floors " << lower << " " << upper << std::endl;
    require(lower == upper, "ambiguous endpoint rounding");
    std::cout << "PASS mu >= " << lower << "/" << S << std::endl;
    return 0;
} catch (const std::exception& e) {
    std::cerr << "FAIL " << e.what() << '\n';
    return 1;
}
