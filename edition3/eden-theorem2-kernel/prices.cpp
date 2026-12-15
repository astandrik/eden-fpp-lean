// Deterministic witness search. The proof checks each submitted integer in Lean.
// Usage: prices PATH_TO_EDEN_V1_WORK_WIDE_CORE_CERT OUTPUT_FILE
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <string>
#include <vector>
#ifdef NDEBUG
#error Enable assertions to validate the input files.
#endif
namespace {
using u32 = std::uint32_t;
using i32 = std::int32_t;
using i64 = std::int64_t;
using page = std::array<i32, 8>;
using wide = __uint128_t;
constexpr u32 words = 13448351, firstStart = 10322058, groups = 275337114;
constexpr i64 scale = 1000000000, denom = scale * 1000, tilt = 14;

struct Link { u32 word, rule; };
struct Rule {
  u32 child[8]{}, rate[8]{};
  explicit Rule(u32 code) {
    for (u32 mask = 0; mask < 8; ++mask) {
      for (u32 bit = 0; bit < 3; ++bit) {
        const u32 op = (code >> (3*bit)) & 7;
        assert(op <= 4);
        if (op == 1 || (op >= 2 && ((mask >> (op-2)) & 1))) child[mask] |= 1u << bit;
      }
      const u32 f = (code >> 9) & 3;
      if (!(f && ((mask >> (f-1)) & 1))) {
        rate[mask] = ((code >> 11) & 7) + __builtin_popcount(mask & (code >> 14));
      }
      assert(rate[mask] <= 4);
      if (f && rate[mask]) assert(child[mask] > mask);
    }
  }
};
i32 checked(i64 x) {
  assert(-2000000000 <= x && x <= 2000000000);
  return static_cast<i32>(x);
}
i64 ceiling(i64 x, i64 y) {
  assert(y > 0);
  return x / y + (x % y > 0);
}
struct Graph {
  std::vector<u32> offset;
  std::vector<Link> links;
  std::vector<Rule> rules;
  std::vector<page> v;
  explicit Graph(const std::string& path)
      : offset(words+1), links(groups), v(words+(words-firstStart)) {
    auto f = std::fopen((path+"/offsets").c_str(),"rb");
    assert(f && std::fread(offset.data(),sizeof(u32),offset.size(),f) == offset.size());
    assert(std::fgetc(f)==EOF && std::fclose(f)==0);
    assert(offset.front()==0 && offset.back()==groups);
    f = std::fopen((path+"/groups").c_str(),"rb");
    assert(f);
    std::vector<u32> byCode(1<<17, UINT32_MAX);
    std::vector<wide> chunk(65536);
    std::uint64_t total = 0, advances = 0;
    for (u32 i = 0; i < words; ++i) {
      const auto a = offset[i], b = offset[i+1];
      assert(a < b && b <= groups && b-a <= 32);
      for (u32 j=a; j<b; ++j) {
        if (j % 65536 == 0) {
          const auto len = std::min<u32>(groups-j,65536);
          assert(std::fread(chunk.data(),sizeof(wide),len,f)==len);
        }
        const auto row = chunk[j % 65536];
        const bool adv = (row >> 83) & 1;
        const u32 code = (row >> 84) & 131071;
        u32 dest = row >> 101;
        assert(dest < words);
        if (adv) {
          assert(dest >= firstStart);
          dest += words-firstStart;
        } else {
          assert(dest < i || (dest == i && ((code >> 9) & 3)));
        }
        auto& id = byCode[code];
        if (id == UINT32_MAX) {
          id = static_cast<u32>(rules.size());
          rules.emplace_back(code);
        }
        links[j] = {dest,id};
        for (auto r : rules[id].rate) {
          total += r;
          advances += adv*r;
        }
      }
    }
    assert(std::fgetc(f)==EOF && std::fclose(f)==0);
    assert(total==2904603012ULL && advances==391389440 && rules.size()==804);
  }
  template<bool drop>
  void sweep() {
    for (u32 i=0; i<words; ++i) {
      // A same-word fill always goes to a strictly larger mask.
      for (int mask=7; mask>=0; --mask) {
        i64 sum = scale, d = -tilt, largest = 0;
        for (u32 j=offset[i]; j<offset[i+1]; ++j) {
          const auto edge=links[j];
          const auto& rule=rules[edge.rule];
          const i64 q=rule.rate[mask];
          if (q==0) continue;
          const i64 c=v[edge.word][rule.child[mask]];
          sum += q*c;
          d += 1000*q;
          if (drop && edge.word < words) largest=std::max(largest,c);
        }
        i64 w=ceiling(1000*sum,d);
        while (drop && w<largest) {
          i64 a=sum,k=d;
          for (u32 j=offset[i]; j<offset[i+1]; ++j) {
            const auto edge=links[j];
            if (edge.word>=words) continue;
            const auto& rule=rules[edge.rule];
            const i64 q=rule.rate[mask];
            if (q==0) continue;
            const i64 c=v[edge.word][rule.child[mask]];
            if (c>w) { a-=q*c; k-=1000*q; }
          }
          const i64 y=ceiling(1000*a,k);
          assert(y<=w);
          if (w==y) break;
          w=y;
        }
        v[i][mask]=checked(w);
      }
    }
  }
  void advance(int relaxation) {
    const i64 base=v[0][0];
    const i64 den=denom+tilt*base;
    assert(den>0);
    for (u32 i=firstStart; i<words; ++i) {
      auto& x=v[words+i-firstStart];
      i64 step=0;
      for (int j=0; j<8; ++j) {
        const auto next=static_cast<i64>(static_cast<__int128>(denom)*(v[i][j]-base)/den);
        if (j==0) step=ceiling(relaxation*(next-x[0]),2);
        x[j]=checked(next+step);
      }
    }
  }
};
}
int main(int argc, char** argv) {
  static_assert(sizeof(page)==32);
  assert(argc==3 && __BYTE_ORDER__==__ORDER_LITTLE_ENDIAN__);
  Graph g(argv[1]);
  // The original run made 26 ordinary sweeps. The last one's input is retained.
  const int prediction[3]={0,1,3};
  for (int j=0; j<25; ++j) {
    g.sweep<false>();
    g.advance(j<15 ? prediction[j%3] : 0);
    std::printf("base %d/25\n",j+1);
    std::fflush(stdout);
  }
  // The earliest occurrence of the last improved rounded quotient was sweep 15.
  for (int j=0; j<15; ++j) {
    g.sweep<true>();
    if (j!=14) g.advance(0);
    std::printf("selected %d/15\n",j+1);
    std::fflush(stdout);
  }
  for (u32 i=0; i<words; ++i)
    for (auto x : g.v[i]) assert(430000000<=x && x<=1390000000);
  auto f=std::fopen(argv[2],"wbx");
  assert(f && std::fwrite(g.v.data(),sizeof(page),words,f)==words);
  assert(std::fclose(f)==0);
}
