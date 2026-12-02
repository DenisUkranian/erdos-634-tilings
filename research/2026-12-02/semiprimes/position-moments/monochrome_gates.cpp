// Exact branching on gates needed by a fixed positive tile at the origin.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>

using Mask = __uint128_t;
const Mask unknown = Mask(1) << 120;
const int units[6][2] = {{1,0},{0,1},{-1,1},{-1,0},{0,-1},{1,-1}};

struct Tile {
    Mask gate;
    std::array<int,6> endpoints;
};
struct Check {
    int c, seed=-1;
    std::vector<Tile> tiles;
    std::vector<std::vector<int>> byrow;
    uint64_t nodes=0;
    int mod(int x) const { return (x%c+c)%c; }
    int point(int x,int y) const { return mod(x)+c*mod(y); }
    Check(int a,int b,int prime): c(prime),byrow(10*c*c) {
        for (int h : {-1,1}) {
            int r=0;
            while (mod((h==1?b:a)*r+(h==1?a:b))) ++r;
            for (int j=0;j<6;j++) {
                if (h*(j%2?-1:1)!=1) continue;
                int k=(j+h+6)%6;
                for (int x=0;x<c;x++) for (int y=0;y<c;y++) {
                    int p=point(x,y), u=point(x-a*units[j][0],y-a*units[j][1]);
                    int v=point(x+b*units[k][0],y+b*units[k][1]);
                    int t=mod(u%c+r*(u/c));
                    int i=j%3*c*c, l=k%3*c*c, g=(3+(h==1))*c*c;
                    std::array<int,6> ids={i+p,l+v,g+u,i+u,l+p,g+v};
                    for (int z=0;z<6;z++) {
                        ids[z]=2*ids[z]+((z>=3) != (h<0));
                        byrow[ids[z]].push_back(tiles.size());
                    }
                    if (h==1 && j==0 && p==0) seed=tiles.size();
                    tiles.push_back({Mask(1)<<(t+c*(h==1)),ids});
                }
            }
        }
        assert(seed>=0);
    }
    static int size(Mask s) {
        return __builtin_popcountll(uint64_t(s))+__builtin_popcountll(uint64_t(s>>64));
    }
    // A returned clause lists optional gates, at least one of which this tile needs.
    // Zero is a contradiction. The sentinel means that depth did not yield a clause.
    Mask reason(int tile,int depth,Mask chosen,Mask forbidden) const {
        auto gate=tiles[tile].gate;
        if (gate&forbidden) return 0;
        if (!(gate&chosen)) return gate;
        if (depth==0) return unknown;
        Mask best=unknown;
        for (int row : tiles[tile].endpoints) {
            Mask clause=0;
            for (int other : byrow[row^1]) {
                Mask sub=reason(other,depth-1,chosen,forbidden);
                if (sub==unknown) {clause=unknown;break;}
                clause|=sub;
            }
            if (!clause) return 0;
            if (clause!=unknown && (best==unknown || size(clause)<size(best))) best=clause;
        }
        return best;
    }
    void branch(Mask chosen,Mask forbidden,int left) {
        ++nodes;
        Mask clause=unknown;
        for (int d=1;d<=8 && clause==unknown;d++)
            clause=reason(seed,d,chosen,forbidden);
        assert(clause!=unknown);
        if (!left) return;
        while (clause) {
            Mask bit=clause&-clause;
            branch(chosen|bit,forbidden,left-1);
            forbidden|=bit;
            clause-=bit;
        }
    }
};
int main(int argc,char** argv) {
    int limit=argc>1?std::stoi(argv[1]):11;
    for (auto s : {std::array<int,3>{33,7,37},{35,13,43}}) {
        Check ck(s[0],s[1],s[2]);
        ck.branch(ck.tiles[ck.seed].gate,0,limit-1);
        std::cout<<s[2]<<" monochrome gate cap "<<limit<<" refuted in "<<ck.nodes<<" nodes"<<std::endl;
    }
}
