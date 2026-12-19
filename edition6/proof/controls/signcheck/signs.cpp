// Direct scalar checks of the two projected inequalities and the two payments.
// The driver sends one rectangle at a time as bounded little-endian integers.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>

using I = std::int64_t;
using Wide = __int128_t;
constexpr I K = I(1) << 60;
constexpr int lanes = 312 * 108;
constexpr int taps = 4 * 24;
constexpr int maxWidth = 4 * 85;

static void require(bool ok, const char* reason) {
    if (!ok) throw std::runtime_error(reason);
}

template<class T>
static std::vector<T> block(std::size_t n) {
    require(n <= 200000, "oversized input");
    std::vector<T> a(n);
    std::cin.read(reinterpret_cast<char*>(a.data()), n * sizeof(T));
    require(bool(std::cin), "truncated input");
    return a;
}

static std::string decimal(Wide x) {
    if (x == 0) return "0";
    if (x < 0) return "-" + decimal(-x);
    std::string out;
    while (x) {
        out.push_back(char('0' + x % 10));
        x /= 10;
    }
    std::reverse(out.begin(), out.end());
    return out;
}

struct Record {
    Wide least = 0;
    I count = 0;
    I negative = 0;
    int position = -1;
    int index = -1;

    void see(Wide slack, int p, int i) {
        if (!count || slack < least) {
            least = slack;
            position = p;
            index = i;
        }
        ++count;
        negative += slack < 0;
    }

    void render(const std::string& name) const {
        std::cout << ",\"" << name << "\":[" << count << ',' << negative
                  << ',' << decimal(least) << ',' << position << ',' << index << ']';
    }
};

static bool owns(int h, int gaps, int x) {
    return x == h || x < h - gaps;
}

// 0 is outside the code mask, 1 is canonical, 2 is the forced high-input extension.
static int membership(int pos, int h, int mark, int other, int om, bool needSide) {
    int t = pos % 312, z = pos / 312 - 54;
    int a = t / 104, offset = (t / 4) % 26 - 12;
    int level = z - std::max(0, offset), input = z + std::min(0, offset);
    if (z < h - 38) return 0;
    bool strong = a == 0 || input + 2 >= level;
    bool donor = strong && owns(level, a, h);
    bool compulsory = mark && (!owns(other, om, h) || (needSide && h == other && om));
    if (compulsory && !donor) return 0;
    if (!strong && !owns(h, mark, level)) return 0;
    if (a && offset == 13) return compulsory ? 2 : 0;
    return 1;
}

struct Projection {
    int used = 0;
    std::array<int, taps> id{};
    std::array<I, taps> weight{};

    Projection(const I* w, int z, int gap) {
        // The low plateau repeats the first entry. Above level 39 the cost is zero.
        // Add coincident tap weights first. Every partial sum is bounded by K.
        std::array<I, maxWidth> merged{};
        for (int q = 0; q != taps; ++q) {
            int level = z + q / 4;
            if (level >= 108 || !w[q]) continue;
            int col = 4 * std::max(level - (39 - gap), 0) + q % 4;
            merged[col] += w[q];
        }
        for (int j = 0; j < 4 * (69 + gap); ++j)
            if (merged[j]) {
                id[used] = j;
                weight[used] = merged[j];
                ++used;
            }
    }

    Wide dot(const I* x) const {
        Wide value = 0;
        for (int j = 0; j < used; ++j)
            value += Wide(weight[j]) * x[id[j]];
        return value;
    }
};

static I bill(const I* w, const I* terms, I head) {
    Wide value = Wide(K) * head;
    for (int i = 0; i < taps; ++i) value += Wide(w[i]) * terms[i];
    require(value >= 0 && value < (Wide(1) << 126), "invalid payment numerator");
    value >>= 71;
    require(value < (Wide(1) << 56), "payment does not fit its field");
    return static_cast<I>(value);
}

static int evaluate() {
    static_assert(sizeof(Wide)==16 && std::numeric_limits<I>::digits==63);
    std::uint32_t endian = 1;
    require(*reinterpret_cast<unsigned char*>(&endian) == 1, "little-endian target required");
    auto h = block<I>(8);
    require(h[0] == 6116024 && h[1] == 1, "wrong stream version");
    require(h[2] >= 0 && h[2] <= 16 && h[3] >= 0 && h[3] <= 2 &&
            h[4] >= 0 && h[4] <= 2 && (h[5] == 0 || h[5] == 1), "invalid centre");
    require(h[6] >= 1 && h[6] <= 256 && (h[7] == 0 || h[7] == 1), "invalid count");
    int d = int(h[2]), m = int(h[3]), n = int(h[4]), group = int(h[5]);
    int lines = int(h[6]), width = (69+d) * 4;
    bool includeOff = h[7];
    require((d || m<=n) && (d!=16 || m==0) && (!group || (!d && m && n)), "unused case");
    auto basis = block<I>(312*taps);
    auto head = block<I>(lanes);
    auto heights = block<I>(lanes);
    auto left = block<I>(4*131);
    auto right = block<I>(4*131);
    auto markL = block<std::uint8_t>(lanes);
    auto markR = block<std::uint8_t>(lanes);
    auto labels = block<std::uint16_t>(lanes);
    auto raw = block<I>(width*276);
    auto cuts = block<I>(lines*(width+2));
    require(std::cin.peek()==std::char_traits<char>::eof(), "trailing input");

    // Products are widened before multiplication or signed addition. The
    // nonnegative stencil has sum <= 2^60. Thus a dot product against any
    // signed 64-bit row has absolute value <= 2^123. The remaining terms
    // keep all margins strictly inside (-2^125,2^125).
    for (int t = 0; t < 312; ++t) {
        Wide s = 0;
        for (int q=0; q<taps; ++q) {
            I v=basis[t*taps+q];
            require(v>=0, "negative weight");
            s += v;
        }
        require(s <= K && K-s <= 29, "bad mass");
    }
    for (I x: head) require(0<=x && x<=K, "invalid head");
    for (I x: heights) require(0<=x && x<=K, "invalid height");
    for (I x: left) require(0<=x && x<=2*K, "invalid left supply");
    for (I x: right) require(0<=x && x<=2*K, "invalid right supply");
    for (I x: raw) require(-2*K<=x && x<2*K, "invalid contact coefficient");
    for (int r=0; r<lines; ++r) {
        const I* x = &cuts[r*(width+2)];
        require(0<=x[width] && x[width]<2*K && 0<=x[width+1] && x[width+1]<2*K,
                "invalid ray payments");
    }
    std::array<Record,3> lstat{}, rstat{}, zero{}, first{}, second{};
    for (int pos=0; pos<lanes; ++pos) {
        int t=pos%312,z=pos/312;
        const I* w=&basis[t*taps];
        int l=membership(pos,-d,m,0,n,group==0);
        int r=membership(pos,0,n,-d,m,group==1);
        require(l==markL[pos] && r==markR[pos], "mask disagreement");
        int id=labels[pos];
        require(0<=id && id<=lines && (r || !id), "invalid or inactive selection");
        if (l || includeOff) {
            I p=bill(w,&left[4*z],head[pos]);
            Projection proj(w,z,d);
            for (int j=0; j<lines; ++j) {
                const I* ray=&cuts[j*(width+2)];
                Wide budget=Wide(ray[width])*heights[pos]+Wide(ray[width+1])*p;
                lstat[l].see(budget-proj.dot(ray),pos,j);
            }
        }
        if (r || includeOff) {
            const I* ray=id ? &cuts[(id-1)*(width+2)] : nullptr;
            I paid=bill(w,&right[4*z],head[pos]);
            first[r].see(Wide(paid)-(id ? ray[width] : 0),pos,id-1);
            second[r].see(Wide(heights[pos])-(id ? ray[width+1] : 0),pos,id-1);
            Projection proj(w,z,0);
            Record& out = id ? rstat[r] : zero[r];
            for (int i=0; i<width; ++i) {
                Wide budget=Wide(K)*(Wide(1024)+(id ? ray[i] : 0));
                out.see(budget-proj.dot(&raw[276*i]),pos,i);
            }
        }
    }
    bool pass=true;
    std::cout << "{\"d\":" << d << ",\"m\":" << m << ",\"n\":" << n << ",\"g\":" << group;
    for (int i=0;i<3;++i) {
        auto suffix=std::to_string(i);
        lstat[i].render("left"+suffix);
        rstat[i].render("right"+suffix);
        zero[i].render("zero"+suffix);
        first[i].render("first"+suffix);
        second[i].render("second"+suffix);
        if (i && (lstat[i].negative || rstat[i].negative || zero[i].negative ||
                  first[i].negative || second[i].negative)) pass=false;
    }
    std::cout << "}\n";
    return pass ? 0 : 2;
}

int main() {
    try {
        return evaluate();
    } catch (const std::exception& ex) {
        std::cerr << ex.what() << '\n';
        return 3;
    }
}
