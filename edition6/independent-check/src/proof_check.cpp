// Reconstruct all signed, cropped projection inequalities from the emitted classes.
// No floating point and no heuristic decisions, including during ray verification.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <vector>
#include <limits>
namespace {
using I=std::int64_t;
using Z=__int128_t;
constexpr I unit=I(1)<<50;
constexpr I scalar=I(1)<<30;
constexpr int dig=78;
constexpr int ny=159;
constexpr int largest=219;
constexpr int forms=828;
struct Pair{I lo,hi;};
struct Row{
   std::array<I,largest+150> q;
   int size;
   bool positive;
   void load(int n,const I* v,int step){
       assert(n>=ny&&n<=largest);
       size=n;
       std::fill_n(q.data(),75,v[0]);
       std::fill_n(q.data()+n+75,75,0);
       positive=true;
       for(int i=0;i<n;i++){
           q[i+75]=v[i*step];
           positive=positive&&q[i+75]>=0;
       }
   }
   Z project(int shift,const Pair* w)const{
       assert(0<=shift && 3*shift<size+75);
       const I* v=q.data()+3*shift;
       Z z=0;
       // |z| <= 78*2^62*2^50 < 2^119
       for(int p=0;p<dig;p++)z+=Z(v[p])*(v[p]<0?w[p].hi:w[p].lo);
       return z;
   }
};
}
extern "C" int verify(int n, int cnt, const Pair* laws,const I* C, const I* beta,
                      const I* tags,const I* choices,I* summary,I* bad){
    assert(n>=ny&&n<=largest&&0<=cnt&&cnt<=79);
    for(int i=0;i<forms*dig;i++)assert(0<=laws[i].lo&&laws[i].lo<=laws[i].hi&&laws[i].hi<unit);
    for(int j=0;j<n*ny;j++)assert(-(I(1)<<62)<=C[j]&&C[j]<(I(1)<<62));
    for(int a=0;a<cnt*ny;a++)assert(-(I(1)<<53)<=beta[a]&&beta[a]<(I(1)<<53));
    for(int a=0;a<cnt;a++){
        Row e;e.load(ny,beta+a*ny,1);
        assert(0<=tags[a]&&tags[a]<ny);
        for(int h=0;h<78;h++){
            if(*std::min_element(e.q.begin()+3*h,e.q.begin()+3*h+dig)>=0){summary[1]+=forms;continue;}
            for(int t=0;t<forms;t++){
                if(e.project(h,laws+dig*t)<0){bad[0]=a;bad[1]=h;bad[2]=t;return 1;}
                summary[0]++;
            }
        }
    }
    std::vector<Row> grid(ny);
    std::vector<int> must;
    for(int j=0;j<ny;j++){
        grid[j].load(n,C+j,ny);
        if(!grid[j].positive)must.push_back(j);
    }
    for(int h=0;h<(n+75)/3;h++){
        std::vector<int> touched;
        for(int j:must)if(*std::min_element(grid[j].q.begin()+3*h,grid[j].q.begin()+3*h+dig)<0)
            touched.push_back(j);
        for(int t=0;t<forms;t++){
            const Pair* w=laws+t*dig;
            I a=choices[h*forms+t];
            if(a<0){
                for(int j:touched){
                    if(grid[j].project(h,w)<0){bad[0]=h;bad[1]=t;bad[2]=j;return 2;}
                }
                summary[2]+=touched.size();summary[3]+=ny-touched.size();
                continue;
            }
            assert(a<cnt);
            Z anchor=grid[tags[a]].project(h,w);
            if(anchor>=0){bad[0]=h;bad[1]=t;bad[2]=a;return 3;}
            Z price=(-anchor+scalar-1)/scalar;
            assert(price>0&&price<(Z(1)<<92));
            const I* b=beta+a*ny;
            for(int j=0;j<ny;j++){
                if(grid[j].positive&&b[j]<=0){summary[3]++;continue;}
                Z q=grid[j].project(h,w);
                Z cost;
                if(__builtin_mul_overflow(price,Z(b[j]),&cost)){bad[0]=h;bad[1]=t;bad[2]=j;return 4;}
                if(q<cost){bad[0]=h;bad[1]=t;bad[2]=j;return 5;}
                summary[2]++;
            }
            summary[4]++;
        }
    }
    return 0;
}
