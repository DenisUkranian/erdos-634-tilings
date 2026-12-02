# Charging a physical supporting line to the opposite short lifts

Suppose the native middle lift B is the only odd short lift of nonzero charge. On the 3431 board B must then use at least four oriented shapes. On the 5063 board either B uses at least four shapes or its positive paired template has standard heading 1, its population is one of 3741, 3827, 3913, 3999, and at least 504 other tiles have long marker B. No charge or shape assumption is made on the even lifts. Both unrestricted counts remain open.

## A total population inequality at any gate

At an arbitrary positioned short lift of population n on either target, choose one neighbor. If m of its tiles point to that neighbor, then 2m ≤ n at an ordinary lift and 2m ≤ n+2 at C. Both hands and all oriented shapes are allowed on the lift. This counts all selected tiles, including any whose long edges cancel. In particular, for any ordinary lift v, if M tiles on other shores have long marker v, its population satisfies

    n(v) + 2M ≤ N + 2.

Indeed each neighbor gets exactly one selected gate, all of their populations are disjoint from v, and only one can be C. This conclusion does not require a restricted number of occupied heights or gates.

Use the short chart, signs and integer endpoint rows of the [positioned endpoint theorem](README.md). For the hand e of the chosen gate put φ(x,y)=x+ry, where r=−a/b for e=+1 and r=−b/a for e=−1 modulo c. As r²−r+1=0, this form is multiplicative on unit rotations. It annihilates every long vector of hand e. Translate the value on the selected gate to zero. Writing U_j=ρ^j, a template (j,h) of projected apex p has projected acute vertices u=p−aφ(U_j), v=p+bφ(U_(j+h)). It belongs to this particular gate exactly when h=e and u=0.

Assign each axis i modulo 3 the zero-one function W_i listed in [the integer certificate](shore_lines.py). For each of the 12 templates and each apex label the checker verifies

    h(W_j(p)−W_j(u)+W_(j+h)(v)−W_(j+h)(p)) + 2·1[selected] ≤ 1.

This is an exhaustive single-tile identity on the cyclic quotient. The first term sums to zero at an ordinary lift by physical endpoint cancellation. The full slant has equal endpoint residues. At C that term sums to one endpoint difference for each of the two axial walls, hence is at least −2. These give the inequalities above. On the 143 control board a separate potential proves 3m ≤ 2n at ordinary lifts and 3m ≤ 2n+2 at C. It tests the same construction with the coefficients appropriate to c=7.

## Whole supports at B

First, B must point towards both native neighbors. Write d=a−b. The odd signed population in each of the two far sectors is zero by hypothesis. In the [standard native cut equations](README.md) the currents from B towards C and T are consequently d(E_C+d)/c−2c and dE_T/c+c, respectively. A zero would force d to divide 2c² or c². Neither is possible for (d,c)=(26,37) or (22,43). The neighbors are at heights 0 and 2, so both hands occur. If B uses at most three shapes, the [joint gate theorem](JOINT_GATES.md) now gives the surviving triple F,H,S at B. F has standard heading j in {1,3,5} and hand −1, H is its half-turn, and the singleton S has heading j−1 and hand +1. Both F and S have positive sign. Their totals satisfy F−H=−2c and S=c. B has at least 2775 or 3741 tiles. On its unique singleton gate the c acute endpoints run once through an affine residue line. The same holds for the apices by translation. This line is transverse to each short axis since both coefficients of the singleton long vector in its short basis are units. Thus exactly one singleton apex occurs in each transverse residue class for each of the two axes.

First consider the axis of the F side of length a. Across all supports in one transverse residue class let D be the number of F apices minus the number of H apices. The oriented short length in the alternating direction character is aD−b. On the other axis it is a−bD, using the counts in that axis's own class. Each class is a union of entire physical supports. Cancellation of the two CCW shores on each support identifies the signed short length with the negative signed length of the incoming long sides. Each incoming long side contributes ±c. No exterior side has marker B. Subdivisions at T-junctions preserve interval length. This argument first cancels on actual supports, then groups supports by residue.

Consequently the number of distinct incoming owners on the first axis is at least the sum of |aD−b|/c across its c classes. Here D ≡ b/a modulo c and the mean D is −2. On the second axis the lower bound is the sum of |a−bD|/c with D ≡ a/b and mean −2. The chord joining the two allowed consecutive D values bracketing −2 minorizes the absolute-value function on the entire allowed arithmetic progression, by convexity. Substitution gives:

| c | First axis, low and high D | Number at high D in interpolating distribution | First axis owners | Second axis, low and high D | Number at high D | Second axis owners |
|---|---|---:|---:|---|---:|---:|
| 37 | −11, 26 | 9 | 487 | −27, 10 | 25 | 97 |
| 43 | −7, 36 | 5 | 373 | −37, 6 | 35 | 131 |

The two owner sets are disjoint since each tile has one long edge. The resulting board floors are 2775+2·584−2=3941 and 3741+2·504−2=4747. The first exceeds 3431. In the second case B has at most 4057 tiles. Its signed total −43 and separate ordinary sign divisibility give its population modulo 86, yielding the four possibilities stated above.

A further consequence for the surviving 5063 case is that every occupied sector at B leading first to height 2 must lead to T. On any other such cut the near bank is empty since all singleton tiles point to T. The sector contains no exterior marker. The physical cut-area identity therefore expresses its doubled axial area in the B chart as the signed area of a closed chain of whole opposite-bank sides. Every such step belongs to cR. Decompose the endpoint-balanced chain into closed walks and translate each walk to start at zero. Every shoelace term is then divisible by c². As its doubled area is ab times the sector population and c is coprime to ab, a nonempty sector needs at least c²=1849 tiles. The entire complement of B contains at most 1322. This argument uses a genuinely empty bank.

## Testing the span on a single support

Write r₀ for the least positive residue b/a modulo c. On a single physical first-axis support let s∈{0,1} count singleton apices and D count F minus H apices. Then aD−bs is a multiple of c. If D is positive and s=0, c divides D and hence aD≥ac. If D is positive and s=1 then D≥r₀. There must be some positive D. Otherwise the c distinct singleton-bearing supports would each have D≤r₀−c, and all others would have D≤0. Their sum would be at most −11c or −7c, contrary to −2c.

The absolute signed short length on a support is at most the length of its intersection with the board. Indeed, away from finitely many vertices there is at most one tile on each side of a contact interval. Two coincident short edges cancel, and any remaining coefficient has absolute value at most one. The positive support just found therefore needs a chord of length at least min(ac,ar₀−b), which is 851 or 1247.

For an independent width calculation rotate the board into the standard height-one chart. With X=b(2a+b), Y=a(a+2b), its vertices are (0,0), X(a+b,−b)/c, Y(b,a)/c. Its maximum chord along U_j equals XY divided by the range of det(U_j,p) on the three vertices. In coordinates with U_j as the first basis vector, the slice length is piecewise linear through the middle vertex, with triangular area equal to half its maximum times the transverse range. This also holds when two levels coincide. For 5063 the three maxima in heading order 1,3,5 are 91805/48, 2303665/2064, 46397/48. Only heading 1 reaches 1247.

## Replay

Run the following from this directory with assertions enabled:

```sh
(python3 shore_lines.py && python3 shore_control.py) | diff - SHORE_LINES.txt
```

The second program rebuilds both complete 143 tilings from their coordinates. It computes directions and lengths from segment endpoints, compares both signed banks on **every individual B support**, reconstructs gate membership from the actual joint-cell tree, and compares each potential sum with the actual exterior differences. The known and macro tilings check 18 and 24 occupied gates respectively. Their B lifts have six oriented shapes, so the triple hypothesis used for the numerical exclusions does not apply.
