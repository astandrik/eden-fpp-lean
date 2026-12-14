// Edition 1. Deterministic destination witnesses. No decision from this generator
// enters the proof: all fields, data routing, prices and geometry are rechecked.
#include <cstdint>
#include <cassert>
#include <algorithm>
#include <numeric>
#include <vector>
#include <string>
#include <array>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <sstream>
#include <map>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>
#include <cstring>
#include <chrono>
using namespace std;
using I=uint32_t;
using B=uint8_t;
using Z=uint64_t;
using Q=unsigned __int128;
using V=vector<I>;
constexpr I L=65536, W=2048, N=13448351, K=275337114;
constexpr size_t BYTES=5792*1024;
struct Word {B b[80];};
struct Input {Z a,b;};
template<class T> const T *load(const string& path,size_t len) {
    int fd=open(path.c_str(),O_RDONLY);
    assert(fd>=0);
    struct stat s{};
    assert(!fstat(fd,&s) && size_t(s.st_size)==len*sizeof(T));
    auto p=mmap(nullptr,len*sizeof(T),PROT_READ,MAP_PRIVATE,fd,0);
    assert(p!=MAP_FAILED);close(fd);return (const T*)p;
}
struct Record {I step;bool both;vector<B> mask;Record(I d=0,bool v=false):step(d),both(v),mask(L){}};
using Series=vector<Record>;
void recurse(const V& v,int depth,I off,Series& result) {
    const I n=I(v.size()),step=I(1)<<depth;
    if(n==2){result[depth].mask[off]=(v[0]==1);return;}
    V inv(n),todo;todo.reserve(32);
    vector<B> marks(n,2);
    for(I i=0;i<n;++i){assert(v[i]<n);inv[v[i]]=i;}
    for(I i=0;i<n;++i)if(marks[i]==2){
        marks[i]=0;todo.push_back(i);
        while(!todo.empty()){
            I a=todo.back();todo.pop_back();
            for(auto b:{a^1u,inv[v[a]^1u]}){
                if(marks[b]==2){marks[b]=B(1-marks[a]);todo.push_back(b);}
                else assert(marks[b]!=marks[a]);
            }
        }
    }
    V lo(n/2),hi(n/2);
    for(I i=0;i<n;i+=2){
        I pos=off+i*step;
        result[depth].mask[pos]=marks[inv[i]];
        result[30-depth].mask[pos]=marks[i];
        lo[i/2]=v[i+marks[i]]/2;
        hi[i/2]=v[i+1-marks[i]]/2;
    }
    recurse(lo,depth+1,off,result);recurse(hi,depth+1,off+step,result);
}
void permute(const V& order,Series& schedule) {
    assert(order.size()==L);
    V sorted=order;sort(sorted.begin(),sorted.end());for(I i=0;i<L;++i)assert(sorted[i]==i);
    Series stages;stages.reserve(31);
    for(int d=0;d<31;++d)stages.emplace_back(1u<<min(d,30-d),true);
    recurse(order,0,0,stages);
    for(auto &stage:stages)
        if(find(stage.mask.begin(),stage.mask.end(),1)!=stage.mask.end())schedule.push_back(std::move(stage));
}
Series gather(const V& x,const V& q) {
    V ids(L),heads,perm(L,L),used(L);
    iota(ids.begin(),ids.end(),0);
    stable_sort(ids.begin(),ids.end(),[&](I a,I b){return q[a]<q[b];});
    map<I,I> addr;
    for(I i=0;i<L;i++)addr[x[i]]=i;
    for(I i=0;i<L;i++)if(i==0||q[ids[i]]!=q[ids[i-1]]){
        heads.push_back(i);perm[i]=addr.at(q[ids[i]]);used[perm[i]]=1;
    }
    I at=0;
    for(I& v:perm)if(v==L){
        while(at<L && used[at])++at;
        assert(at<L);v=at++;
    }
    Series schedule;schedule.reserve(80);
    permute(perm,schedule);
    heads.push_back(L);
    for(I d=1;d<L;d*=2){
        Record r(d,false);bool any=false;
        for(size_t j=0;j+1<heads.size();j++){
            I h=heads[j],len=heads[j+1]-h;
            if(len<=d)continue;
            any=true;fill_n(r.mask.begin()+h,min(d,len-d),B(1));
        }
        if(any)schedule.push_back(std::move(r));
    }
    V inv(L);for(I j=0;j<L;j++)inv[ids[j]]=j;
    permute(inv,schedule);assert(schedule.size()<=80);
    return schedule;
}
vector<pair<I,I>> cover(const V& q,V& x) {
    V u=q;sort(u.begin(),u.end());u.erase(unique(u.begin(),u.end()),u.end());
    I free=L-I(u.size());
    vector<pair<I,I>> gaps,pieces;
    for(I j=0;j+1<u.size();++j)
        if(u[j]/W==u[j+1]/W)gaps.emplace_back(u[j+1]-u[j]-1,j);
    sort(gaps.begin(),gaps.end());
    V merged(u.size());
    for(auto [gap,j]:gaps){
        if(gap>free)break;free-=gap;merged[j]=1;
    }
    I start=0;
    for(I j=0;j<u.size();j++)if(!merged[j]){
        I a=u[start],n=u[j]+1-a;
        pieces.emplace_back(a,n);
        for(I r=0;r<n;r++)x.push_back(a+r);
        start=j+1;
    }
    assert(x.size()<=L&&pieces.size()<=6553);
    x.resize(L,0);return pieces;
}
void attach(Word& dst,const Input &g) {
    Q desc=(Q(g.a)|(Q(g.b)<<64))&((Q(1)<<101)-1);
    assert(dst.b[35] < 16);
    Z tail=Z(desc)&((Z(1)<<36)-1);
    Z prev=0;memcpy(&prev,dst.b+32,8);prev|=tail<<28;
    memcpy(dst.b+32,&prev,8);
    desc>>=36;
    for(int j=0;j<8;j++){
        B* ptr=dst.b+40+5*j;
        assert(ptr[4]==0&&ptr[3]<128);
        ptr[3]|=B((desc&1)<<7);
        ptr[4]=B((desc>>1)&255);
        desc>>=9;
    }
    assert(desc==0);
}
void build(I block,const Word *words,const I* offsets,const Input *groups,ofstream& out,ofstream& log,bool packed){
    I a=W*block,n=min(W,N-a);
    assert(block<6567 && 0<n && a+n<=N);
    V q(L);
    vector<Input> fields(L);
    for(I i=0;i<n;++i){
        I l=offsets[a+i],r=offsets[a+i+1];assert(l<=r&&r<=K&&r-l<=32);
        for(I j=l;j<r;j++){
            I k=(j-l)*W+i;
            fields[k]=groups[j];q[k]=I((groups[j].b>>37)&0xffffff);
            assert(q[k]<N);
        }
    }
    V x;
    auto pieces=cover(q,x);
    Series steps=gather(x,q);I bits=max(8u,8*I((steps.size()+7)/8));
    vector<Q> masks(L);
    ostringstream order;order<<'[';
    for(size_t j=0;j<steps.size();j++){
        auto &r=steps[j];I d=r.step;
        if(j)order<<", ";
        order<<'('<<d<<','<<(r.both?"true":"false")<<')';
        V y=x;
        for(I i=0;i<L;i++)if(r.mask[i]){
            assert(i+d<L);
            y[i+d]=x[i];if(r.both)y[i]=x[i+d];
            masks[i]|=Q(1)<<j;
        }
        x.swap(y);
    }
    order<<']';
    assert(x==q);
    vector<B> buffer(BYTES);
    for(I i=0;i<L;i++){
        Word dst=words[q[i]];
        if(packed)attach(dst,fields[i]);
        memcpy(buffer.data()+80*i,dst.b,80);
        memcpy(buffer.data()+80*L+(bits/8)*i,&masks[i],bits/8);
    }
    for(I j=0;j<pieces.size();j++){
        auto [b,len]=pieces[j];Z z=b+(Z(len)<<24);
        memcpy(buffer.data()+90*L+5*j,&z,5);
    }
    I depth=0;while((1u<<depth)<pieces.size())++depth;
    log<<block<<' '<<pieces.size()<<' '<<depth<<' '<<bits<<' '<<order.str()<<'\n';
    out.write(reinterpret_cast<const char*>(buffer.data()),buffer.size());
}
int main(int argc,char**argv){
    assert(argc>=6);
    auto t=chrono::steady_clock::now();
    string path=argv[1];
    const auto *words=load<Word>(path+"/words",N);
    const auto *offsets=load<I>(path+"/offsets",N+1);
    const auto *groups=load<Input>(path+"/groups",K);
    assert(offsets[N]==K && words[0].b[0]==0);
    bool packed=string(argv[2])=="packed";
    assert(packed||string(argv[2])=="plain");
    ofstream out(argv[3],ios::binary),log(argv[4]);
    for(int j=5;j<argc;j++)build(I(stoul(argv[j])),words,offsets,groups,out,log,packed);
    out.flush();log.flush();assert(out&&log);
    cout<<"certificate "<<argc-5<<" pages in "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<" s\n";
}
