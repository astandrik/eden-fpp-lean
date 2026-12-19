#include <algorithm>
#include <cassert>
#include <cstdint>
#include <vector>

using I = std::int64_t;
using Z = __int128_t;
constexpr int atoms=78;
constexpr int forms=828;
constexpr int bits=61;
constexpr I one=I(1)<<bits;

struct Pair {
    I a,b;
};
inline I signedJet(const Pair* a, const Pair* b){
    Z v=0;
    for(int k=0;k<9;++k){
        const I x=a[k].a, y=b[k].a;
        v+=Z(x)*y;
        v+=Z(std::min<I>(x,0))*b[k].b;
        v+=Z(std::min<I>(y,0))*a[k].b;
    }
    const I out=I(v>>78);
    assert(-one/1000<=out && out<=one/1000);
    return out;
}
inline I dot(const Pair* a,const I* b){
    Z v=0;
    for(int k=0;k<atoms;k++){
        v+=Z(b[k])*a[k].a;
        if(b[k]<0)v+=Z(b[k])*a[k].b;
    }
    auto out=v>>bits;
    assert(-(Z(1)<<62)<out && out<(Z(1)<<62));
    return I(out);
}

extern "C" void price(int n,const Pair* law,const Pair* q,const Pair* basis,
                      const I* C,I* V,I* T,I* low,I* first){
    // C in column-major order, central 90 incoming atoms for each outgoing coordinate.
    for(int z=0;z<5;++z){
        for(int f=0;f<forms;++f){
            const int l=z*forms+f;
            for(int j=0;j<n;++j){
                I a=signedJet(q+l*9,basis+(z*n+j)*9);
                T[l*n+j]=a;
                low[j]=std::min(a,low[j]);
                I b=dot(law+atoms*f,C+j*90+3*z)+a;
                V[l*n+j]=b;
                first[j]=std::min(first[j],b);
            }
        }
    }
}
extern "C" void suspect(int n,const Pair* law,const I* V,const I* low,I* out){
    for(int z=0;z<5;z++){
        for(int f=0;f<forms;f++){
            const int l=z*forms+f;
            I k=dot(law+atoms*f,low+3*z);
            I b=0;
            for(int j=48;j<138;j++)b=std::min(b,V[l*n+j]+k);
            out[l]=b;
        }
    }
}
