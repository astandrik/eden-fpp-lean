// Optional exponential clock comparison at p/1000 for the same graph.
namespace clock_tilt {
using Huge = __int128;
constexpr Wide q=1000, base=q*S;

Price apply(const Row& r,const Edge* low,const Byte* high,const Price* v,const Price* w,int p) {
    Wide cost[8]={S,S,S,S,S,S,S,S};
    for (int j=0;j<r.length;++j) {
        const int c=code(low[j],high[j]);
        const auto& d=(j<r.advances?v:w)[low[j]>>8];
        for (int m=0;m<8;++m) cost[m]+=Wide(rate[c%nRates][m])*d.v[transfer[c/nRates][m]];
    }
    Price out{};
    for (int m=7;m>=0;--m) {
        for(int j=0;j<3;++j) if (!(m&(1<<j)))
            cost[m]+=Wide(r.fill[j][other_bits(m,j)]) * out.v[m|(1<<j)];
        out.v[m]=bounded(ceil_div(q*cost[m],int(q*r.total[m]-p)));
    }
    return out;
}

void verify(const Row& r,const Edge* low,const Byte* high,const Price* v,
            const Price* w,const Price& here,int p) {
    for (int m=0;m<8;++m) {
        auto wt=[&](int x) -> Wide { return base+Wide(p)*x; };
        Wide total=0;
        int seen=0;
        auto add=[&](int count,int x) { total+=count*wt(x); seen+=count; };
        for(int j=0;j<3;++j) if (!(m&(1<<j)))
            add(r.fill[j][other_bits(m,j)],here.v[m|(1<<j)]);
        for (int k=r.length;k>0;--k) {
            const int c=code(low[k-1],high[k-1]);
            const Price& d=(k<=r.advances?v:w)[low[k-1]>>8];
            add(rate[c%nRates][m],d.v[transfer[c/nRates][m]]);
        }
        check(seen==r.total[m],"clock count");
        const Wide d=q*seen-p;
        const Wide slack=d*wt(here.v[m])-q*total;
        check(0<=slack && slack<d*p,"clock tilt rounding");
    }
}
void prices(const std::vector<Row>& rows,const std::vector<Edge>& low,
            const std::vector<Byte>& high,std::size_t og,std::size_t seed,int p) {
    check(p>0 && p<=40,"positive tilt");
    constexpr int schedule[]={0,1,3,0,1,3,0,1,3,0,1,3,0,1,3,0,0,0,0,0};
    constexpr int sweeps=int(sizeof(schedule)/sizeof(int));
    const auto n=rows.size();
    std::vector<Price> v(n),w(n);
    for (int step=0;step<sweeps;++step) {
        std::size_t offset=0;
        bool last=step+1==sweeps;
        for (std::size_t i=0;i<n;++i) {
            const auto& row=rows[i];
            w[i]=apply(row,low.data()+offset,high.data()+offset,v.data(),w.data(),p);
            if(last) verify(row,low.data()+offset,high.data()+offset,v.data(),w.data(),w[i],p);
            offset+=row.length;
        }
        check(offset==low.size(),"tilted edge count");
        if (last) {
            Wide best=-4LL*S, denom=base, minv=2*S, maxv=-2*S;
            std::size_t arg=8*og;
            for (std::size_t i=og;i<n;++i) for (int m=0;m<8;++m) {
                Wide x=v[i].v[m],delta=Wide(w[i].v[m])-x,div=base+p*x;
                minv=std::min(minv,x);maxv=std::max(maxv,x);
                check(div>0,"start price sign");
                if (Huge(delta)*denom>Huge(best)*div) {
                    best=delta;denom=div;arg=8*i+m;
                }
            }
            check(best>0,"tilt sign");
            Wide bound=Wide((Huge(base)*best+denom-1)/denom);
            for (std::size_t i=og;i<n;++i) for (int m=0;m<8;++m) {
                Wide x=v[i].v[m],y=w[i].v[m];
                check(Huge(base)*(y-x)<=Huge(bound)*(base+p*x),"step inequality");
            }
            check(Huge(base)*best>Huge(bound-1)*denom,"nonminimal rounding");
            std::cout << "CERT p=" << p << " q=" << q << " scale=" << S
                      << " B=" << bound << " seed=" << v[seed].v[0] << " min=" << minv
                      << " max=" << maxv << " num=" << best << " den=" << denom
                      << " arg=" << arg << " starts=" << 8*(n-og) << " checks=" << 8*n << std::endl;
            break;
        }
        const int shift=w[0].v[0], k=schedule[step];
        const Wide den=base+Wide(p)*shift;
        for (std::size_t i=og;i<n;++i) {
            auto& cur=w[i];
            for (int& x:cur.v) x=bounded(Wide(Huge(base)*(Wide(x)-shift)/den));
            if (k) {
                const Wide c=ceil_div(k*(Wide(cur.v[0])-v[i].v[0]),2);
                for (int& x:cur.v) x=bounded(Wide(x)+c);
            }
        }
        v.swap(w);
    }
}
} // namespace clock_tilt
