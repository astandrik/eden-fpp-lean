// Recheck all lower inequalities from the class records. This code does not
// call the grouping algorithm or use any floating-point operations.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <vector>
namespace {
using I=std::int64_t;
using Z=__int128_t;
constexpr int laws=875;
constexpr int ny=159;
constexpr int nx=219;
constexpr int m=78;
constexpr I cap=I(1)<<62;
struct Weight { I low, high; };
struct Plane {
    std::array<I,nx+150> data{};
    bool good=true;
    void load(int n,const I* x,int stride) {
        std::fill_n(data.data(),75,x[0]);
        for(int i=0;i<n;i++){
            I v=x[i*stride];
            assert(-cap<=v && v<cap);
            good=good && v>=0;
            data[i+75]=v;
        }
    }
    bool nonnegative(int h)const {
        auto p=data.data()+3*h;
        return good||*std::min_element(p,p+m)>=0;
    }
    Z dot(const Weight* w,int h)const {
        const I* f=data.data()+3*h;
        Z s=0;
        for(int i=0;i<m;i++){
            // Absolute sum < 78*2^62*2^50 < 2^119.
            s+=Z(f[i])*(f[i]>=0?w[i].low:w[i].high);
        }
        return s;
    }
};
}
extern "C" int verify_grid(int n,const I* low,const I* raw,int offset,I* bad){
    assert(n>=ny&&n<=nx&&offset>=0&&offset<=n-ny);
    for(int i=0;i<n;i++)for(int j=0;j<ny;j++){
        I b=raw[std::max(0,i-offset)*ny+j];
        if(low[i*ny+j]>b){bad[0]=i;bad[1]=j;return 3;}
    }
    return 0;
}
extern "C" int verify_projection(int n,int count,int scale,const Weight* q,const I* c,
            const I* rays,const I* selected,const I* left,const I* right,I* stats,I* bad){
    assert(n>=ny&&n<=nx&&n%3==0&&count>=0&&count<=2048&&scale>=0&&scale<=62);
    for(int i=0;i<laws*m;i++)assert(0<=q[i].low&&q[i].low<=q[i].high&&q[i].high<(I(1)<<50));
    for(int a=0;a<count;a++){
        Plane ray;ray.load(ny,rays+a*ny,1);
        for(int h=0;h<78;h++){
            if(ray.nonnegative(h)){stats[0]+=laws;continue;}
            for(int t=0;t<laws;t++){
                int code=laws*h+t;
                if(!right[code]){stats[1]++;continue;}
                if(ray.dot(q+t*m,h)<0){bad[0]=a;bad[1]=h;bad[2]=t;return 1;}
                stats[2]++;
            }
        }
    }
    std::vector<Plane> cols(ny);
    for(int j=0;j<ny;j++)cols[j].load(n,c+j,ny);
    for(int h=0;h<(n+75)/3;h++){
        std::vector<int> need;
        std::array<bool,ny> free{};
        for(int j=0;j<ny;j++){
            free[j]=cols[j].nonnegative(h);
            if(!free[j])need.push_back(j);
        }
        for(int t=0;t<laws;t++){
            int code=laws*h+t;
            if(!left[code]){stats[3]+=ny;continue;}
            auto w=q+t*m;
            I index=selected[code];
            assert(0<=index&&index<=count);
            if(!index){
                for(int j:need)if(cols[j].dot(w,h)<0){bad[0]=h;bad[1]=t;bad[2]=j;return 2;}
                stats[4]+=need.size();stats[5]+=ny-need.size();continue;
            }
            const I* b=rays+(index-1)*ny;
            for(int j=0;j<ny;j++){
                if(free[j]&&b[j]<=0){stats[5]++;continue;}
                // Product < 2^125. In this witness each price is a power of two.
                if(cols[j].dot(w,h)<Z(b[j])*(Z(1)<<scale)){bad[0]=h;bad[1]=t;bad[2]=j;bad[3]=index;return 2;}
                stats[4]++;
            }
            stats[6]++;
        }
    }
    return 0;
}
