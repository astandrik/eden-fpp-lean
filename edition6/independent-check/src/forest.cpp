// Directed integer lower bounds over two compact families of shifted laws.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <limits>

namespace {
using I=std::int64_t;
using Z=__int128_t;
constexpr int N=828;
constexpr int H=2*N-1;
constexpr int B=78;
constexpr int X=219;
constexpr int Y=159;
constexpr I one=I(1)<<61;
constexpr I unit=I(1)<<58;
constexpr int maxFail=20000;
struct Span {I lo,hi;};
using Vec=std::array<Span,B>;
using Row=std::array<I,B>;
struct Node{int l,r,a,b;};
struct Tree{
    std::array<Node,H> part{};
    std::array<Vec,H> weights{};
    int next=N;
    int grow(int a,int b){
        if(a+1==b)return a;
        int m=(a+b)/2;
        int u=grow(a,m),v=grow(m,b),w=next++;
        part[w]={u,v,a,b};
        for(int i=0;i<B;i++)weights[w][i]={
          std::min(weights[u][i].lo,weights[v][i].lo),
          std::max(weights[u][i].hi,weights[v][i].hi)};
        return w;
    }
    explicit Tree(const Span* law){
        for(int j=0;j<N;++j){
            part[j]={-1,-1,j,j+1};
            Z lo=0,hi=0;
            for(int k=0;k<B;++k){
                Span c=law[j*B+k];assert(0<=c.lo&&c.lo<=c.hi&&c.hi<=unit);
                weights[j][k]=c;lo+=c.lo;hi+=c.hi;
            }
            assert(lo<=unit&&hi>=unit&&hi-lo<=B);
        }
        int top=grow(0,N);
        assert(top==H-1&&next==H);
    }
};
inline Z eval(const Span* w,const I* row){
    Z out=0;
    for(int j=0;j<B;j++){
        I x=row[j];
        out+=Z(x)*(x<0?w[j].hi:w[j].lo);
    }
    return out;
}
struct Corr{
    int size;
    std::vector<I> values;
    void init(int n,const I* t,const Tree& tr){
        size=n;
        values.resize(5*H*n);
        for(int h=0;h<5;h++){
            I* base=values.data()+h*H*n;
            std::copy_n(t+h*N*n,N*n,base);
            for(int a=N;a<H;a++){
                const I* p=base+tr.part[a].l*n;
                const I* q=base+tr.part[a].r*n;
                I* r=base+a*n;
                for(int k=0;k<n;k++)r[k]=std::min(p[k],q[k]);
            }
        }
    }
    const I* get(int h,int a)const{return values.data()+((h+2)*H+a)*size;}
};
inline bool near(int h){return -2<=h&&h<=2;}
inline int index(int h,int k,int n){
    int i=3*(h+18)+k;
    return std::min(n,std::max(i,0));
}
struct Search{
    const Tree& tree;
    int nx;
    int extra;
    Corr lt,rt;
    std::vector<I> matrix;
    I* stats;
    I* failures;
    int cap;
    int refine;
    int hr=0;
    int ir=0;
    std::array<I,X+1> lower{};
    std::array<int,Y+1> rslot{};
    bool stop=false;
    const I* first=nullptr;
    bool takes(int h,int z,int depth){
        ++stats[2];
        const Span* w=tree.weights[z].data();
        int pos=3*(h+18);
        Z cost=0;
        if(0<=pos&&pos+B<=nx)cost=eval(w,lower.data()+pos);
        else for(int j=0;j<B;j++){
            I t=lower[index(h,j,nx)];cost+=Z(t)*(t<0?w[j].hi:w[j].lo);
        }
        if(near(h)){
            const I* ref=lt.get(h,z);
            const auto& cw=tree.weights[ir];
            int rh=3*(hr+18);
            if(0<=rh&&rh+B<=Y)cost+=eval(cw.data(),ref+rh);
            else for(int j=0;j<B;j++){
                int m=rslot[j];I t=m==Y?0:ref[m];cost+=Z(t)*(t<0?cw[j].hi:cw[j].lo);
            }
        }
        if(cost>=0){++stats[3];return true;}
        if(z<N){
            if(ir>=N)return false;
            if(stats[4]>=cap){stop=true;return true;}
            I* p=failures+4*stats[4]++;
            p[0]=h;p[1]=z;p[2]=hr;p[3]=ir;
            return true;
        }
        if(depth<=0&&ir>=N)return false;
        Node part=tree.part[z];
        return takes(h,part.l,depth-1)&&takes(h,part.r,depth-1);
    }
    bool test(int u){
        ++stats[0];
        ir=u;
        const Span* w=tree.weights[u].data();
        const I* T=near(hr)?rt.get(hr,u):nullptr;
        I lowest=0;
        for(int i=0;i<nx;i++){
            const I* row=matrix.data()+i*(Y+1);
            Z a=0;int pos=3*(hr+18);
            if(0<=pos&&pos+B<=Y)a=eval(w,row+pos);
            else for(int j=0;j<B;j++){
                I t=row[rslot[j]];a+=Z(t)*(t<0?w[j].hi:w[j].lo);
            }
            // Every projected vector has mass at most one.
            a=std::max(a>>58,-Z(one));
            I val=I(a)+(T?T[i]:0);
            assert(-2*one<val && val<2*one);
            lower[i]=val;
            lowest=std::min(lowest,val);
        }
        lower[nx]=0;
        int depth=refine;
        bool need=near(hr);
        if(!need){
            for(int j=0;j<B;j++){
                int k=rslot[j];
                if(k<Y && w[j].hi && first[k]<0){need=true;break;}
            }
        }
        if(need)for(int h=-2;h<=2;h++)if(!takes(h,H-1,depth))return false;
        if(lowest<0){
            if(lower[0]<0){
                if(ir>=N)return false;
                else{++stats[5];}
            }
            // x=15 extra laws at near offsets h=-1..2, with zero correction.
            // Their charged counterparts are equal since the x=15 jump vanishes.
            for(int h=-43;h<=34+extra;h++)if(!near(h)){
                int pos=3*(h+18);
                int a=std::max(0,pos),b=std::min(nx,std::max(1,pos+B));
                if(a>=b||*std::min_element(lower.data()+a,lower.data()+b)>=0)continue;
                if(!takes(h,H-1,depth))return false;
            }
        }
        return true;
    }
    void recurse(int u){
        if(test(u)){stats[1]++;stats[6]+=tree.part[u].b-tree.part[u].a;return;}
        assert(u>=N);
        auto p=tree.part[u];
        recurse(p.l);recurse(p.r);
    }
    explicit Search(const Tree& t):tree(t){}
    void run(int d,const I* data,const I* a,const I* b,const I* mins,I* out,I* f,int dep){
        nx=Y+3*d;extra=d;first=mins;stats=out;failures=f;cap=maxFail;refine=dep;
        assert(0<=d&&d<=20);
        matrix.assign(nx*(Y+1),0);
        for(int i=0;i<nx;i++)for(int j=0;j<Y;j++){
            I x=data[i*Y+j];assert(-one<=x && x<=one);
            matrix[i*(Y+1)+j]=x;
        }
        lt.init(Y,a,tree); rt.init(nx,b,tree);
        for(hr=-43;hr<=34;hr++){
            for(int j=0;j<B;j++)rslot[j]=index(hr,j,Y);
            I before=stats[6];
            recurse(H-1);assert(stats[6]-before==N);
            if(stop){stats[7]++;return;}
        }
        assert(stats[6]==78*N);
    }
};
}

extern "C" void forest(int gap,const Span* laws,const I* C,const I* T2,
                       const I* T3,const I* mins,I* stats,I* out,int depth){
    auto tree=new Tree(laws);
    Search w(*tree);
    w.run(gap,C,T2,T3,mins,stats,out,depth);
    delete tree;
}
