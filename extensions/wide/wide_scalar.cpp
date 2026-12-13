// SPDX-License-Identifier: Apache-2.0
// Independent scalar audit of selective retention. Based on quick_scalar.cpp.
// The ordinary-word encoding, score, lift and cap are reconstructed using
// 128-bit lanes. No Python index tables or ordering assumptions are imported.
// Optional: compile with -DWIDE_TILT and -I pointing at the directory containing
// tilt3.hpp to check the three positive exponential tilts after the main sweeps.
// Run wide_scalar --selftest for width, projection and conditional controls.
// wide_scalar N states.bin low.bin high.bin limit accelerated ordinary Gmode Omode Tmode Mmode boost
// One state = x[N], h[3] (255 absent), phase, count, length, rec (u32 LE).
// Each accelerated sweep performs two scalar predictions. Each ordinary
// sweep uses only the full prices. The reported B precedes any correction.
// Slots run by (lag,row), starting with advances. The two streams store
// low=(index<<8)|(code&255) as u32 LE and high=code>>8 as a byte.
// Checks closure from the five-site seed, including all eight conditions,
// without assuming that arbitrary states or bit patterns are reachable.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>

using Bits = unsigned __int128;
using Half = std::uint64_t;
struct Settings {
    std::array<int,4> modes;
    int boost;
};
using Wide = std::int64_t;
using Byte = std::uint8_t;
using Edge = std::uint32_t;
enum { G, O, T, M };
constexpr int S = 1000000000;
constexpr int limit[] = {4,3,3,2};
constexpr int alphabet[] = {8,7,9,6};
constexpr int raw_lags[][9] = {
    {0,16,8,4,12,7,15,31}, {0,8,4,2,6,3,7},
    {0,8,4,2,1,5,3,7,6}, {0,4,2,1,3,6}
};
struct Failure { const char *why; int slot; };
constexpr void check(bool valid, const char *why, int slot = -1) {
    if (!valid) throw Failure{why,slot};
}
constexpr Bits bit(int k) { return Bits(1) << k; }
constexpr int pop(Bits x) {
    return __builtin_popcountll(Half(x)) + __builtin_popcountll(Half(x>>64));
}
constexpr int low_bit(Bits x) {
    check(x!=0,"empty bitset");
    return Half(x) ? __builtin_ctzll(Half(x)) : 64+__builtin_ctzll(Half(x>>64));
}
constexpr Bits take(Bits &set) {
    const Bits x = set & (Bits(0) - set);
    set ^= x;
    return x;
}

// Enumerate the two rank spaces separately in increasing raw-code order.
using Values = std::array<Byte,8>;
constexpr int nMaps = 86, nRates = 27;
constexpr auto transfers() {
    std::array<Values,nMaps> result{};
    int rank=0;
    for (int k=0; k<125; ++k) {
        const int from[3]={k%5,k/5%5,k/25};
        bool valid=true;
        for (int i=0; i<3; ++i)
            for (int j=0; j<i; ++j)
                if (from[i]>=2 && from[i]==from[j]) valid=false;
        if (!valid) continue;
        for (int m=0; m<8; ++m) {
            const bool known[5]={false,true,bool(m&1),bool(m&2),bool(m&4)};
            for (int i=0; i<3; ++i)
                if (known[from[i]]) result[rank][m] |= 1<<i;
        }
        ++rank;
    }
    check(rank==nMaps,"transfer table");
    return result;
}
constexpr auto rates() {
    std::array<Values,nRates> result{};
    int rank=0;
    for (int k=0; k<64; ++k) {
        const int ordinary=k%8, mask=k/8, full=ordinary+pop(mask);
        if (full<1 || full>4) continue;
        for (int m=0; m<8; ++m)
            result[rank][m]=Byte(ordinary+pop(m&mask));
        ++rank;
    }
    check(rank==nRates,"rate table");
    return result;
}
constexpr auto transfer=transfers();
constexpr auto rate=rates();
constexpr int code(Edge low, Byte high) {
    return int(low&255) + (int(high)<<8);
}
constexpr Edge le32(const Byte *x) {
    return Edge(x[0]) | (Edge(x[1])<<8) | (Edge(x[2])<<16) | (Edge(x[3])<<24);
}

struct State {
    Bits sites, reflected;
    Edge rec;
    Byte h[3], phase, count, length;
};
struct Row {
    Byte length, advances, total[8];
    // For a missing position, index the four cases by the other two bits.
    Byte fill[3][4];
};
constexpr int other_bits(int mask, int missing) {
    const int lower=(1<<missing)-1;
    return (mask&lower) | ((mask>>1)&~lower);
}
struct Stats {
    std::size_t suppressed=0, deep=0, third=0, all_given=0, extra_only=0;
    std::size_t forced=0, effective=0, rim_tags=0;
    std::size_t cross[3]={};
    int max_charge=0, max_total=0;
};
struct Projection { Bits kept, targets; int phase; };

template<int N> struct Geometry {
    // Lag-major bitsets. Each of five lanes is a cyclic N-bit row mask.
    static constexpr Bits all = bit(5*N)-1, lane = bit(N)-1, ones = all/lane;
    static constexpr Bits rotate(Bits x, int k) {
        const Bits wrap = ones*(bit(k)-1);
        return ((x<<k) & (all ^ wrap)) | ((x>>(N-k)) & wrap);
    }
    static constexpr Bits reflect(Bits x) {
        Bits y = x & ones;
        for (int i=1; i<N; ++i) y |= ((x>>i) & ones) << (N-i);
        return y;
    }
    static constexpr Bits near(Bits x) { return rotate(x,1) | rotate(x,N-1); }
    static constexpr Bits adjacent(Bits x) {
        return near(x) | ((x<<N) & all) | (x>>N);
    }
    static constexpr Bits bracket(Bits x, Bits y) {
        return (rotate(x,1) & rotate(y,N-1)) | (rotate(y,1) & rotate(x,N-1));
    }
    static constexpr Bits site(int h) { return h == 255 ? 0 : bit(h); }
    static constexpr Bits isolated(Bits rows) { return rows & ~near(rows); }

    // inner: minimum < D-1. front: minimum < D. Positions at D and absent
    // positions have the same influence on their neighbors in all five modes.
    static constexpr Bits exposed(int mode, Bits inner, Bits front) {
        const Bits far=lane^front;
        switch(mode) {
        case 0: return 0;
        case 7: return lane^near(front);
        case 8: return (lane^near(inner)) & near(far);
        case 9: return lane^near(inner);
        case 10: return near(far);
        default: throw Failure{"unsupported exposure mode",-1};
        }
    }

    static constexpr Projection project(Bits y, const Settings &cfg) {
        // c[k] means minimum <= k. A lag k above the minimum is forced
        // by the run rule exactly when both neighbors have minimum >= k.
        const Bits leaders = y & lane, backing = (y>>N) & lane;
        const Bits c1 = leaders | backing, m1 = c1 ^ leaders;
        Bits c2 = c1 | ((y>>(2*N)) & lane);
        Bits c3 = c2 | ((y>>(3*N)) & lane);
        Bits c4 = c3 | ((y>>(4*N)) & lane);
        const int n = pop(leaders);
        check(n>0,"no leader");
        const int p = n==1 ? (m1 ? O : G) : (n==2 ? T : M);
        const Bits inner=(p==G ? c2 : (p==M ? leaders : c1));
        const Bits front=(p==G ? c3 : (p==M ? c1 : c2));
        const Bits eligible=exposed(cfg.modes[p],inner,front);
        // Only a *first* occupied position at D is suppressed. A deeper
        // backing site of a nearer position must still be restored normally.
        Bits &deepest=(p==G ? c4 : (p==M ? c2 : c3));
        deepest &= front | eligible;
        const Bits m2=c2^c1, m3=c3^c2;
        Bits need1 = m1 | isolated(leaders), need2 = m2 | isolated(c1);
        Bits need3 = m3 | isolated(c2), slot1=0, slot2=0, slot3=0, slot4=0;
        if (p==G) {
            need1 |= leaders;
            need2 |= leaders;
            slot3 = (leaders & bracket(m2,lane^c3)) | (m2 & bracket(leaders,lane^c3));
            slot4 = leaders & bracket(m3,lane^c4);
        } else if (p==O) {
            need1 |= leaders;
            slot2 = (leaders & bracket(m1,lane^c2)) | (m1 & near(lane^c2));
        } else {
            slot1 = leaders;
            Bits flankLeaders = leaders;
            if (p==T) {
                slot2 = leaders & (~backing | bracket(leaders,lane^c2));
                flankLeaders &= near(leaders);
            }
            slot2 |= m1 & bracket(flankLeaders & backing,lane^c2);
            // The bare-leader inference is made only in phase T.
            if (p==T) need2 |= m1 & bracket(flankLeaders & ~backing,lane^c2);
        }
        Bits required = leaders | (need1<<N) | (need2<<(2*N));
        Bits earlier = (lane^leaders) | ((lane^c1)<<N) | ((lane^c2)<<(2*N));
        if (p!=M) {
            required |= need3<<(3*N);
            earlier |= (lane^c3)<<(3*N);
        }
        if (p==G) {
            required |= ((c4^c3) | isolated(c3))<<(4*N);
            earlier |= (lane^c4)<<(4*N);
        }
        earlier &= ~((lane^eligible)<<(limit[p]*N));
        const Bits slots = (slot1<<N) | (slot2<<(2*N)) | (slot3<<(3*N)) | (slot4<<(4*N));
        const Bits kept = required | (slots & y);
        return {kept, earlier | (slots & ~kept), p};
    }

    static constexpr State decode(const Byte *x, const Settings &cfg) {
        const int p=x[N+3];
        check(p<=M,"phase");
        Bits raw=0;
        for (int i=0; i<N; ++i) {
            check(x[i]<alphabet[p],"digit");
            const int r=raw_lags[p][x[i]];
            for (int k=0; k<=limit[p]; ++k)
                if (r & (1<<k)) raw |= bit(k*N+i);
        }
        const auto proj=project(raw,cfg);
        const Bits s=proj.kept;
        check(proj.phase==p && !(raw & ~s),"digit projection");
        check((s & 1) && (s & bit(N)),"anchor");
        check(x[N+4]>0 && x[N+4]<=96 && x[N+5]>0 && x[N+5]<=6*N,"row sizes");
        for (int j=0; j<3; ++j)
            check(x[N+j]==255 || (x[N+j]>=N && x[N+j]<5*N),"tag index");
        return {s,reflect(s),le32(x+N+6),{x[N],x[N+1],x[N+2]},Byte(p),x[N+4],x[N+5]};
    }

    static constexpr void tags(const State &s, Bits targets, const Settings &cfg, Stats &stats) {
        Bits occupied=0;
        for (int k=0; k<=limit[s.phase]; ++k) occupied |= (s.sites>>(k*N)) & lane;
        Bits candidates=all & ~(s.sites | targets) & adjacent(targets);
        const Bits rim=(lane^occupied)<<(N*limit[s.phase]);
        int score[3]={}, label[3]={255,255,255};
        while (candidates) {
            const Bits t=take(candidates), neighbors=adjacent(t);
            const int h=low_bit(t);
            const int value=12*(5-h/N) + 3*pop(neighbors & s.sites)
                            + 2*pop(neighbors & targets) - 6*int(bool(s.sites & bit(h%N)))
                            + ((rim&t) ? cfg.boost : 0);
            // Candidates arrive in increasing (lag,row) order, so preserve ties.
            for (int j=0; j<3; ++j) {
                if (value<=score[j]) continue;
                for (int k=2; k>j; --k) {
                    score[k]=score[k-1];
                    label[k]=label[k-1];
                }
                score[j]=value;
                label[j]=h;
                break;
            }
        }
        for (int j=0; j<3; ++j) {
            check(s.h[j]==label[j],"tag selection",j);
            stats.rim_tags += bool(site(label[j]) & rim);
        }
    }

    static constexpr Bits filter(const State &s, Bits targets, int cap, Stats &stats) {
        // Count cyclic runs directly at each threshold. A full ring has
        // no 0->1 boundary, and contributes zero excess components.
        Bits seen=0, isolated_new=0;
        int charge=0;
        for (int lag=0; lag<limit[s.phase]; ++lag) {
            seen |= (s.sites>>(lag*N)) & lane;
            const int runs=pop(seen & ~rotate(seen,1));
            if (runs>1) charge+=runs-1;
            isolated_new |= (lane & ~(seen | near(seen)))<<(lag*N);
        }
        check(charge<=cap,"fragmentation");
        stats.max_charge=std::max(stats.max_charge,charge);
        if (charge<cap) return targets;
        stats.suppressed+=pop(targets & isolated_new);
        return targets & ~isolated_new;
    }

    static constexpr Bits mapped(int h, int anchor, int sign) {
        if (h==255) return 0;
        return bit((h/N)*N + (anchor+N+sign*(h%N))%N);
    }
    static constexpr bool lift(const State &dest, const Values &flags, Bits y,
                               Bits h0, Bits h1, Bits h2, bool advance,
                               const Values &mult, const Settings &cfg, Stats &stats) {
        const auto proj=project(y,cfg);
        if (proj.phase!=dest.phase) return false;
        const Bits missing=proj.kept & ~y;
        if (missing) {
            // A single hidden source must be necessary for this clock.
            // multiplicities have already been checked from the physical grid.
            if (advance || mult[0] || mult[7]!=1) return false;
            const Bits forced=(mult[1] ? h0 : 0) | (mult[2] ? h1 : 0) | (mult[4] ? h2 : 0);
            if (missing!=forced || pop(forced)!=1) return false;
            ++stats.forced;
        }
        Bits anchors=proj.kept & (proj.kept>>N) & lane;
        while (anchors) {
            const int a=low_bit(take(anchors));
            for (int sign=1; sign>=-1; sign-=2) {
                if (rotate(sign>0 ? dest.sites : dest.reflected,a)!=proj.kept) continue;
                const Bits t0=mapped(dest.h[0],a,sign), t1=mapped(dest.h[1],a,sign);
                const Bits t2=mapped(dest.h[2],a,sign);
                if ((t0|t1|t2) & proj.kept) continue;
                bool valid=true;
                for (int j=0; j<8; ++j) {
                    const Bits known=y | ((j&1) ? h0 : 0) | ((j&2) ? h1 : 0) | ((j&4) ? h2 : 0);
                    // Even when a hidden bit is needed for an ordinary
                    // position, all active masks must physically supply it.
                    if (mult[j] && (proj.kept & ~known)) return false;
                    const int mask=int(bool(known & t0)) + 2*int(bool(known & t1))
                                   + 4*int(bool(known & t2));
                    if (mask!=flags[j]) valid=false;
                }
                if (valid) return true;
            }
        }
        return false;
    }

    static constexpr Row audit(const State *states, std::size_t n, std::size_t i,
                               const Edge *low, const Byte *high, int cap, const Settings &cfg, Stats &stats) {
        const auto &s=states[i];
        const Bits r=s.sites;
        const auto proj=project(r,cfg);
        check(proj.phase==s.phase && proj.kept==r && !(proj.targets & r),"restored projection");
        check((proj.targets & lane)==(lane & ~r),"lag-zero targets");
        tags(s,proj.targets,cfg,stats);
        // Select the three positions BEFORE suppressing isolated targets.
        const Bits targets=filter(s,proj.targets,cap,stats);
        const Bits h[3]={site(s.h[0]),site(s.h[1]),site(s.h[2])};
        const Bits nh[3]={adjacent(h[0]),adjacent(h[1]),adjacent(h[2])};
        Edge rec=0;
        int exits[3]={};
        for (int j=0; j<3; ++j) {
            exits[j]=pop(nh[j] & targets);
            rec |= Edge(pop(nh[j] & r)+8*exits[j])<<(6*j);
            stats.deep+=s.h[j]!=255 && s.h[j]/N>limit[s.phase];
        }
        stats.third+=h[2]!=0;
        int cross=0;
        for (int a=0; a<3; ++a) {
            for (int b=a+1; b<3; ++b) {
                const bool linked=(nh[a] & h[b])!=0;
                rec |= Edge(linked)<<(18+cross);
                stats.cross[cross++]+=linked;
            }
        }
        check(s.rec==rec,"entry/exit/cross record");

        Bits advances=r & lane, internal=targets & adjacent(r|h[0]|h[1]|h[2]);
        const int na=pop(advances);
        check(s.length==na+pop(internal),"slot count");
        Bits active[8]={};
        int total[8]={};
        for (int m=0; m<8; ++m)
            active[m]=r | ((m&1) ? h[0] : 0) | ((m&2) ? h[1] : 0) | ((m&4) ? h[2] : 0);
        for (int k=0; k<s.length; ++k) {
            const bool advance=k<na;
            const Bits t=advance ? take(advances) : take(internal);
            const Bits neighbors=advance ? t : adjacent(t);
            const Edge j=low[k]>>8;
            const int kind=code(low[k],high[k]);
            check(j<n && kind<nMaps*nRates,"edge index/code",k);
            check(advance || j<i,"internal order",k);
            const auto &dest=states[j];
            check(!advance || dest.phase<=O,"advance destination",k);
            check(s.phase>O || dest.phase!=M,"scratch overlap",k);
            const auto &multiplicity=rate[kind%nRates];
            const auto &flags=transfer[kind/nRates];
            stats.all_given+=flags[0]==7;
            stats.extra_only+=multiplicity[0]==0;
            for (int m=0; m<8; ++m) {
                const int observed=pop(active[m] & neighbors);
                check(observed==multiplicity[m],"arrow multiplicity",k);
                total[m]+=observed;
                stats.effective+=(observed>0);
            }
            // Keep the original row frame. Lag 5 after a shift is beyond
            // every cutoff and cannot contribute to a required site or tag.
            const Bits y=(advance ? ((r<<N)&all) : r) | t;
            const Bits h0=advance ? ((h[0]<<N)&all) : h[0];
            const Bits h1=advance ? ((h[1]<<N)&all) : h[1];
            const Bits h2=advance ? ((h[2]<<N)&all) : h[2];
            check(lift(dest,flags,y,h0,h1,h2,advance,multiplicity,cfg,stats),"no common lift",k);
        }
        check(total[0]==s.count,"ordinary rate");
        Row row{s.length,Byte(na),{},{}};
        for (int m=0; m<8; ++m) {
            int ordinary=s.count, fills=0;
            for (int j=0; j<3; ++j) {
                if (m & (1<<j)) {
                    ordinary+=exits[j];
                } else {
                    const int incoming=pop(active[m] & nh[j]);
                    row.fill[j][other_bits(m,j)]=Byte(incoming);
                    fills+=incoming;
                }
            }
            check(total[m]==ordinary,"exit rate");
            total[m]+=fills;
            check(total[m]>=1 && total[m]<=108,"total rate");
            row.total[m]=Byte(total[m]);
            stats.max_total=std::max(stats.max_total,total[m]);
        }
        return row;
    }
};

struct Price { std::int32_t v[8]; };
constexpr Wide ceil_div(Wide q, int d) {
    check(d>0,"denominator");
    return q/d + (q%d>0);
}
constexpr std::int32_t bounded(Wide x) {
    check(-2*S<=x && x<=2*S,"price range");
    return std::int32_t(x);
}
constexpr Price evaluate(const Row &r, const Edge *low, const Byte *high,
                         const Price *old, const Price *fresh) {
    Wide cost[8]={S,S,S,S,S,S,S,S};
    for (int k=0; k<r.length; ++k) {
        const int c=code(low[k],high[k]);
        const auto &multiplicity=rate[c%nRates];
        const auto &flags=transfer[c/nRates];
        const auto &dest=(k<r.advances ? old : fresh)[low[k]>>8];
        for (int m=0; m<8; ++m)
            cost[m]+=Wide(multiplicity[m])*dest.v[flags[m]];
    }
    Price out{};
    // Each fill increases the mask. Read even the same-index advances
    // strictly from old, independent of any batching used by the producer.
    for (int m=7; m>=0; --m) {
        for (int j=0; j<3; ++j) {
            if (!(m & (1<<j)))
                cost[m]+=Wide(r.fill[j][other_bits(m,j)])*out.v[m|(1<<j)];
        }
        out.v[m]=bounded(ceil_div(cost[m],r.total[m]));
    }
    return out;
}
// C++ integer division truncates toward zero. Both scalar roundings use
// floor((numerator + floor(denominator/2)) / denominator), ties upward.
constexpr Wide floor_div(Wide num, int den) {
    check(den>0,"floor denominator");
    return num/den - (num%den<0);
}
constexpr std::int32_t scalar_row(const Row &r, const Edge *low, const Byte *high,
                                  const std::int32_t *old, const std::int32_t *fresh) {
    Wide num=0;
    int den=0;
    for (int k=0; k<r.length; ++k) {
        const auto &multiplicity=rate[code(low[k],high[k])%nRates];
        const int weight=multiplicity[0]+multiplicity[7];
        const auto val=(k<r.advances ? old : fresh)[low[k]>>8];
        num+=Wide(weight)*val;
        den+=weight;
    }
    const int ordinary=r.total[0]-r.fill[0][0]-r.fill[1][0]-r.fill[2][0];
    check(den>0 && den<=216 && den==ordinary+r.total[7],"scalar rate");
    return bounded(floor_div(num+den/2,den));
}
constexpr int scalar_sweep(const Row *rows, std::size_t n, const Edge *low, const Byte *high,
                           const std::int32_t *old, std::int32_t *fresh, std::size_t &i) {
    check(n>0 && old!=fresh,"scalar buffers");
    std::size_t offset=0;
    for (i=0; i<n; ++i) {
        fresh[i]=scalar_row(rows[i],low+offset,high+offset,old,fresh);
        offset+=rows[i].length;
    }
    const int shift=fresh[0];
    for (i=0; i<n; ++i) fresh[i]=bounded(Wide(fresh[i])-shift);
    return shift;
}
constexpr int prediction_scale(int size) { return size<500000 ? 1024 : 1; }
constexpr Wide adjustment(int q1, int q2, int scale) {
    return floor_div(Wide(14)*q1+Wide(59)*q2+10*scale,20*scale);
}
constexpr void center(Price &w, int shift, Wide correction) {
    for (int m=0; m<8; ++m) w.v[m]=bounded(Wide(w.v[m])-shift+correction);
}

#ifdef WIDE_TILT
#include "tilt3.hpp"
#endif

std::size_t bytes(std::ifstream &input) {
    if (!input) throw std::runtime_error("cannot open input");
    const std::streamoff n=input.tellg();
    if (n<=0 || !input.seekg(0)) throw std::runtime_error("empty or unseekable input");
    return std::size_t(n);
}
void read_exact(std::ifstream &input, void *p, std::size_t n) {
    if (!input.read(static_cast<char*>(p),std::streamsize(n)))
        throw std::runtime_error("short read");
}

template<int N> void run(const char *state_path, const char *low_path, const char *high_path,
                         int cap, int accelerated, int ordinary, const Settings &cfg, std::size_t &i) {
    using Geo=Geometry<N>;
    std::ifstream in(state_path,std::ios::binary|std::ios::ate);
    std::ifstream lower(low_path,std::ios::binary|std::ios::ate);
    std::ifstream higher(high_path,std::ios::binary|std::ios::ate);
    const auto size=bytes(in), low_bytes=bytes(lower), high_bytes=bytes(higher);
    constexpr int stride=N+10;
    const auto n=size/stride;
    check(size%stride==0 && n>0 && n<=bit(24),"state file size");

    std::vector<State> states(n);
    std::size_t counts[4]={}, seeds=0, seed=0, num_edges=0;
    int max_d=0;
    constexpr int block=4096;
    std::array<Byte,stride*block> buf{};
    for (i=0; i<n; ++i) {
        if (i%block==0) read_exact(in,buf.data(),stride*std::min<std::size_t>(block,n-i));
        auto &s=states[i];
        s=Geo::decode(buf.data()+stride*(i%block),cfg);
        if (i) check(states[i-1].phase>=s.phase,"phase order");
        ++counts[s.phase];
        if (s.phase==G && s.sites==Geo::ones) { ++seeds; seed=i; }
        max_d=std::max(max_d,int(s.count));
        num_edges+=s.length;
    }
    check(seeds==1,"seed [31,0,...,0]");
    for (int p=0; p<4; ++p) check(counts[p]>0,"missing phase");
    check(low_bytes==sizeof(Edge)*num_edges && high_bytes==num_edges,"edge file size");
    const auto og=counts[M]+counts[T], g=og+counts[O];
    if (N>=12 && accelerated) check(8*counts[M]>=2*n-og,"scratch capacity");
    std::cout << "N=" << N << " limit=" << cap << " states=" << n
              << " MTOG=" << counts[M] << ',' << counts[T] << ',' << counts[O] << ',' << counts[G]
              << " edges=" << num_edges << " seed=" << seed << " max_d=" << max_d << std::endl;
    std::vector<Edge> low(num_edges);
    std::vector<Byte> high(num_edges);
    read_exact(lower,low.data(),low_bytes);
    read_exact(higher,high.data(),high_bytes);
    const std::uint16_t one=1;
    if (*reinterpret_cast<const unsigned char*>(&one)!=1)
        for (auto &e : low) e=le32(reinterpret_cast<const Byte*>(&e));

    std::vector<Row> rows(n);
    std::size_t offset=0;
    Stats stats;
    for (i=0; i<n; ++i) {
        const auto &s=states[i];
        rows[i]=Geo::audit(states.data(),n,i,low.data()+offset,high.data()+offset,cap,cfg,stats);
        offset+=s.length;
        if (i+1==n || s.phase!=states[i+1].phase)
            std::cout << "verified phase=" << "GOTM"[s.phase] << " through_states=" << i+1
                      << " through_edges=" << offset << std::endl;
    }
    check(offset==num_edges,"edge accounting");
    std::vector<State>().swap(states);
    std::cout << "lifts=" << offset << " flags_checked=" << 8*offset
              << " all_given=" << stats.all_given << " extra_only=" << stats.extra_only
              << " deep_tags=" << stats.deep << " three_tags=" << stats.third
              << " cross_01_02_12=" << stats.cross[0] << ',' << stats.cross[1] << ',' << stats.cross[2]
              << " max_total=" << stats.max_total << " max_charge=" << stats.max_charge
              << " suppressed_targets=" << stats.suppressed
              << " effective_masks=" << stats.effective << " forced_lifts=" << stats.forced
              << " rim_tags=" << stats.rim_tags << std::endl;

    const Wide passes=Wide(accelerated)+ordinary;
    if (passes==0) {
        std::cout << "OK geometry_only conditions=" << 8*n << std::endl;
        return;
    }
    std::vector<Price> v(n), w(n);
    std::vector<std::int32_t> q0(accelerated ? n : 0), q1(q0.size());
    for (Wide step=0; step<passes; ++step) {
        const int relax=int(step<accelerated);
        Wide upper=std::numeric_limits<Wide>::min();
        int lo=2*S, hi=-2*S, min_o=2*S, min_g=2*S, min_v=2*S, max_v=-2*S;
        int old_lo=2*S, old_hi=-2*S, max_og=-2*S;
        std::size_t arg=0;
        offset=0;
        for (i=0; i<n; ++i) {
            const auto &r=rows[i];
            w[i]=evaluate(r,low.data()+offset,high.data()+offset,v.data(),w.data());
            offset+=r.length;
            for (int m=0; m<8; ++m) {
                const int value=w[i].v[m], before=v[i].v[m];
                old_lo=std::min(old_lo,before);
                old_hi=std::max(old_hi,before);
                lo=std::min(lo,value);
                hi=std::max(hi,value);
                // Only G and O start the next column.
                if (i<og) continue;
                const Wide delta=Wide(value)-before;
                if (delta>upper) { upper=delta; arg=8*i+m; }
                max_og=std::max(max_og,value);
                min_v=std::min(min_v,before);
                max_v=std::max(max_v,before);
                if (i>=g) min_g=std::min(min_g,value);
                else min_o=std::min(min_o,value);
            }
        }
        const int shift=w[0].v[0], seed_price=v[seed].v[0], seed_new=w[seed].v[0];
        int size=0, scale=0, q_shift1=0, q_shift2=0;
        if (relax) {
            // Only O and G are read from the previous scalar buffer.
            for (i=og; i<n; ++i) {
                q0[i]=bounded(Wide(w[i].v[0])-v[i].v[0]-shift);
                size=std::max(size,q0[i]<0 ? -q0[i] : q0[i]);
            }
            scale=prediction_scale(size);
            for (i=og; i<n; ++i) q0[i]=bounded(Wide(q0[i])*scale);
            q_shift1=scalar_sweep(rows.data(),n,low.data(),high.data(),q0.data(),q1.data(),i);
            q_shift2=scalar_sweep(rows.data(),n,low.data(),high.data(),q1.data(),q0.data(),i);
            for (i=0; i<og; ++i) w[i]=Price{};
            for (i=og; i<n; ++i) center(w[i],shift,adjustment(q1[i],q0[i],scale));
        } else {
            for (i=0; i<n; ++i) center(w[i],shift,0);
        }
        v.swap(w);
        std::cout << "sweep=" << step+1 << " relax=" << relax << " B=" << upper
                  << " arg=" << arg/8 << ',' << arg%8 << " W_min=" << lo << " W_max=" << hi
                  << " min_O=" << min_o << " min_G=" << min_g << " min_OG=" << std::min(min_o,min_g)
                  << " V_min_OG=" << min_v << " V_max_OG=" << max_v
                  << " V_seed=" << seed_price << " W_seed=" << seed_new
                  << " shift=" << shift << " V_min=" << old_lo << " V_max=" << old_hi
                  << " W_min_OG=" << std::min(min_o,min_g) << " W_max_OG=" << max_og;
        if (relax)
            std::cout << " residual_maxabs=" << size << " q_scale=" << scale
                      << " q_shift1=" << q_shift1 << " q_shift2=" << q_shift2;
        std::cout << std::endl;
    }
    std::cout << "OK scale=" << S << " conditions=" << 8*n << " starts=" << 8*(n-og)
              << " prices=" << 8*n*passes << " scalar_sweeps=" << 2*Wide(accelerated) << std::endl;
#ifdef WIDE_TILT
    std::vector<Price>().swap(v);
    std::vector<Price>().swap(w);
    std::vector<std::int32_t>().swap(q0);
    std::vector<std::int32_t>().swap(q1);
    for (int p : {13,14,15}) clock_tilt::prices(rows,low,high,og,seed,p);
#endif
}

int nonnegative(const char *text) {
    int value=0;
    if (!*text) throw std::runtime_error("empty numeric argument");
    for (; *text; ++text) {
        if (*text<'0' || *text>'9' ||
            value>(std::numeric_limits<int>::max()-(*text-'0'))/10)
            throw std::runtime_error("expected a nonnegative integer");
        value=value*10+(*text-'0');
    }
    return value;
}

template<int N> void selftest() {
    using Geo=Geometry<N>;
    check(pop(Geo::all)==5*N,"lane width");
    for (int k=0;k<5*N;++k) {
        Bits b=bit(k);
        int row=k%N;
        Bits neighbors=bit(k-row+(row+1)%N)|bit(k-row+(row+N-1)%N);
        if (k>=N) neighbors|=bit(k-N);
        if (k<4*N) neighbors|=bit(k+N);
        check(low_bit(b)==k && Geo::adjacent(b)==neighbors,"lane neighbors");
        check(Geo::reflect(Geo::reflect(b))==b,"reflection");
        for (int j=0;j<N;++j) check(Geo::rotate(b,j)==bit(k-row+(row+j)%N),"rotation");
    }
    for (int mode:{0,7,8,9,10}) for (int d=2;d<=4;++d) {
        for (int i=0;i<N;++i) for(int a=0;a<=d+1;++a)for(int b=0;b<=d+1;++b) {
            Bits pre=0,front=0;
            if(a<d-1) pre|=bit((i+N-1)%N);
            if(b<d-1) pre|=bit((i+1)%N);
            if(a<d) front|=bit((i+N-1)%N);
            if(b<d) front|=bit((i+1)%N);
            bool both=a>=d-1 && b>=d-1;
            bool far=a>=d || b>=d;
            bool expected=mode==7 ? (a>=d && b>=d)
                          : mode==8 ? both&&far : mode==9 ? both : mode==10&&far;
            check(bool(Geo::exposed(mode,pre,front)&bit(i))==expected,"exposure");
        }
    }
    Settings cfg{{0,0,0,0},4};
    const Bits leaders=bit(0)|bit(1), backing=bit(N);
    const auto t=Geo::project(leaders|backing|bit(N+2),cfg);
    const auto m=Geo::project(leaders|bit(N-1)|backing|bit(N+2),cfg);
    check(t.phase==T && (t.kept&bit(2*N+2)),"missing T recovery");
    check(m.phase==M && !(m.kept&bit(2*N+2)),"forbidden M recovery");
    const Bits y=Geo::ones|bit(3*N+2),force=bit(4*N+2);
    const Bits wanted=y|force;
    const State s{wanted,Geo::reflect(wanted),0,{255,255,255},G,1,1};
    Values flags{}, rates1{}, rates2{}, rates3{};
    for(int j=0;j<8;++j){
        rates1[j]=Byte(j&1);rates2[j]=Byte(pop(j&3));rates3[j]=1;
    }
    Stats st{};
    check(Geo::lift(s,flags,y,force,0,0,false,rates1,cfg,st),"unique source rejected");
    check(!Geo::lift(s,flags,y,force,0,0,true,rates1,cfg,st),"forced advance accepted");
    check(!Geo::lift(s,flags,y,force,bit(N+2),0,false,rates2,cfg,st),"two sources accepted");
    check(!Geo::lift(s,flags,y,force,0,0,false,rates3,cfg,st),"ordinary source accepted");
    check(!Geo::lift(s,flags,y,bit(4*N+1),0,0,false,rates1,cfg,st),"wrong origin accepted");
    rates1[2]=1;
    check(!Geo::lift(s,flags,y,force,0,0,false,rates1,cfg,st),"inactive support accepted");
    check(Geo::lift(s,flags,wanted,0,0,0,false,rates3,cfg,st),"ordinary lift rejected");
    flags[7]=1;
    check(!Geo::lift(s,flags,wanted,0,0,0,false,rates3,cfg,st),"spurious flag accepted");
    std::cout<<"checked width "<<N<<" bits "<<5*N<<std::endl;
}

void selftest_all() {
    selftest<6>();selftest<7>();selftest<9>();selftest<12>();selftest<13>();selftest<14>();
    check(ceil_div(-5,2)==-2 && floor_div(-5,2)==-3 && adjustment(-2,0,1)==-1,"rounding");
    Row r{};
    r.length=r.advances=1;
    for(int m=0;m<8;++m)r.total[m]=1;
    const Edge low=0;
    const Byte high=0;
    Price v{};
    for(int m=0;m<8;++m)v.v[m]=-123;
    const Price fresh=evaluate(r,&low,&high,&v,nullptr);
    for(int m=0;m<8;++m)check(fresh.v[m]==S-123,"one-arrow price");
#ifdef WIDE_TILT
    for(int p : {13,14,15}){
        auto w=clock_tilt::apply(r,&low,&high,&v,nullptr,p);
        clock_tilt::verify(r,&low,&high,&v,nullptr,w,p);
        clock_tilt::prices({r},{low},{high},0,0,p);
    }
#endif
    std::cout<<"PASS small controls"<<std::endl;
}

int main(int argc, char **argv) {
    std::size_t i=0;
    try {
        if (argc==2 && std::string(argv[1])=="--selftest"){ selftest_all();return 0; }
        if (argc!=13) throw std::runtime_error(
            "usage: wide_scalar N states.bin low.bin high.bin limit accelerated ordinary Gmode Omode Tmode Mmode boost");
        const int width=nonnegative(argv[1]), cap=nonnegative(argv[5]);
        const int accelerated=nonnegative(argv[6]), ordinary=nonnegative(argv[7]);
        Settings cfg{};
        for(int p=0;p<4;++p) {
            const int mode=nonnegative(argv[8+p]);
            check(mode==0 || (7<=mode && mode<=10),"unsupported exposure mode");
            cfg.modes[p]=mode;
        }
        cfg.boost=argv[12][0]=='-' ? -nonnegative(argv[12]+1) : nonnegative(argv[12]);
        check(cfg.boost>=-128 && cfg.boost<=127,"int8 boost");
        using Runner=decltype(&run<6>);
        constexpr Runner runners[]={run<6>,run<7>,nullptr,run<9>,nullptr,nullptr,run<12>,run<13>,run<14>};
        if (width<6 || width>14 || !runners[width-6])
            throw std::runtime_error("width must be 6, 7, 9, 12, 13 or 14");
        runners[width-6](argv[2],argv[3],argv[4],cap,accelerated,ordinary,cfg,i);
        return 0;
    } catch (Failure e) {
        std::cerr << "FAIL row=" << i << " slot=" << e.slot << ' ' << e.why << '\n';
    } catch (const std::exception &e) {
        std::cerr << "FAIL " << e.what() << '\n';
    }
    return 1;
}
