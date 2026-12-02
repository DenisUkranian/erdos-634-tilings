# Three oriented shapes using both hands

In either target F2 tiling an ordinary positioned short lift using both hands and at most three distinct oriented shapes must have **exactly three**. Two are a half-turn pair. The third exchanges their length-a and length-b axes. The population of this lift is **at least 1554 at 3431 and 2064 at 5063**, irrespective of its charge. In particular there are at most two such lifts on either board.

There is a whole-board strengthening of the [two-shape theorem](README.md). If every charged odd lift uses at most two shapes, the balanced native middle lift B uses **at least four oriented shapes**. These results allow arbitrary heights, reflections, translations and contact subdivisions.

## Which triples can occur?

Work in the standard short chart and use the physical gate and torus endpoint identities from [the preceding proof](README.md). A singleton hand means that only one template of that hand occurs. On a gate of this hand all long steps have the same directed nonzero residue. In fact, in the short residue plane the starting multiplicity is invariant under that step: the opposite bank has zero residue displacement, and so does the complete slant at any ordinary native endpoint. Taking endpoint boundary of the physical cut proves the claim before taking a vector sum. The gate is an affine line of c residues and the step generates its direction. Thus its inventory consists of equal counts at every point of this line. Its total is a multiple of c and all its tiles have the same sign.

Consider the character normal to these lines, evaluated at a primitive c-th root. The three endpoint columns are those in the [two-shape proof](README.md), one row per unoriented axis. In 168 of the 180 mixed-hand triples the singleton column is independent of the span of the other two. The [exact checker](three_hands.py) forms the determinant, and when necessary the two-column minors, in the integer group ring of the cyclic quotient. Evaluation is zero exactly when all c coefficients agree, by the prime cyclotomic polynomial. At this character the singleton entries sum to zero but each opposite-hand column has nonzero entry sum, since its long direction has a different kernel. This also proves independence if the other two columns have rank one. Galois conjugation covers every nontrivial character of this quotient.

In those 168 cases the singleton inventory consequently has equal population on every gate. This is impossible. At most two directions from the short lift lead to an exterior marker. Each of the other at least c−2 singleton gates has nonzero current. Its exterior-free component has a nonzero parity charge by the standard cut identities. The [disjoint branch reserve](../monochromatic-lifts/README.md) costs at least five or seven blocks there, respectively, even if it contains a monochromatic lift. These disjoint components alone exceed the available 91 or 116 ordinary blocks. With just two shapes of opposite hands the singleton column is likewise independent at its gate character, by the same unequal entry sums. This excludes that case as well.

The twelve remaining triples are the rotations and reflections of a singleton (0,+) with opposite-hand headings 1 and 4, as the enumeration verifies. For their calculation instead normalize the paired hand to + and take its template of the singleton's sign as heading 0. Write F,H for the apex residue counts of (0,+),(3,+), and S for those of the singleton (1,−). The coordinate normalization preserves relative signs. The arguments below that refer to standard signed native currents use their original frame.

## Population in a surviving triple

Use the basis of short steps A=a and B'=bρ in the residue plane. In these coordinates the paired shapes have short steps (1,0),(0,1) and their opposites. The singleton has steps (0,m),(n,0), with m=a/b and n=b/a modulo c, represented in 1,...,c−1. Put |S|=cs and |F|−|H|=ck. The latter is integral in blocks by ordinary sign divisibility. With T the translation acting on measures, the two axis rows give

    F(x,y) = H(x−1,y) + Σ_{i=1}^n S(x−i,y) + r(y)
           = H(x,y+1) + Σ_{i=1}^m S(x,y+i) + u(x).

For instance the first row factors as (1−T_{−A})(F−T_A H)=(T_{nA}−1)S. Dividing the geometric series leaves a function invariant along A. The other row factors in the B' direction. The sums of r and u are k−ns and k−ms.

Write subscripts for line sums at fixed x, or z=x−y. S is uniform on each occupied singleton gate line, hence S_x and S_z are constant s: its direction (n,m) is transverse to both fibers since n and m are distinct and nonzero. Summing the first equation yields F_z(t)=H_z(t−1)+k. A paired gate at label t has signed difference F_z(t+1)−H_z(t−1), divisible by c by its vector congruence. Similarly F_x(t)=H_x(t−1)+k=H_x(t)+ms+cu(t). Therefore

    H_z(t)−H_z(t−1) ≡ −k,      H_x(t)−H_x(t−1) ≡ k−ms  (mod c).

If c does not divide s, one of the two increments is nonzero. In that direction each marginal of H runs through all residues; so does the marginal of F, by the translate formula. Both populations are at least c(c−1)/2. For s≥6 this gives c(c+5) including S. If c divides s then s≥c. The whole-lift charge has magnitude at most 20c or 30c by the [parity variation bound](README.md). Since its sign-normalized value is cs+|F|−|H|, the population in this case is at least 2cs−20c or 2cs−30c, which also suffices.

For s≤5 a stronger projection uses w=x+vy where v=−n/m modulo c. This labels the singleton apex lines (a fixed translate of its acute-endpoint gate labels). Let S_w(t)=c I(t). For balanced populations k=−s put

    D_x(t)=Σ_{i=1}^n S_w(t−i)−(n+1)s,
    D_y(t)=Σ_{i=1}^m S_w(t+iv)−(m+1)s.

The two rows above reduce to F_w(t)=H_w(t−1)+D_x(t)=H_w(t+v)+D_y(t). Their difference reconstructs H_w up to a constant since 1+v is nonzero. For free sign totals replacing −s by k adds the same constant to both D terms. Thus one may shift the two reconstructed profiles independently for a necessary lower bound. Subtract the minimum from each; for balanced totals subtract a common minimum. Translation of the label circle leaves the price invariant. The checker independently substitutes the reconstructed profiles into the original, unfactored endpoint columns.

| Singleton blocks | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|
| Minimum projected total with free sign totals, 3431 | 2257 | 2146 | 2109 | 1924 | 2109 |
| Same, 5063 | 3139 | 2924 | 2709 | 3010 | 2881 |

Every multiplicity pattern is covered: put one occurrence at label zero and enumerate the other s−1 labels as a multiset. By linearity their profiles are sums of translates of the unit profile before subtracting minima. All calculations use integers. These floors exceed c(c+5) for the five small cases, proving the stated population bounds. Equality in a quotient calculation has no implied geometric realization.

## The native middle lift when odd charges use at most two shapes

By the [positioned two-shape theorem](README.md), B is balanced, both native banks are noncancelling, and there is either one remote odd charge −c or a nested pair −2c,+c in standard signs. Every such charged odd lift costs at least c². A mixed-hand triple at B needs at least c(c+5); two remote charges would exceed N. Suppose only one occurs.

Every B-owned gate current is divisible by c: a gate has either just the singleton shape or two antipodal shapes. On the C,T sectors let E,O denote the actual far even and odd signed totals. With d=a−b the respective B currents are d(E+d)/c−O−2c and dE/c−O+c; on other sectors use dE/c−O. The corrected even sums in blocks are strictly smaller than c in magnitude and gcd(c,d)=1, so the even term vanishes in every formula. The only odd charge is −c. Thus the list of nonzero B currents in blocks is (−1,+1) if this charge is in the C sector, (−2,+2) if in the T sector, and (−2,+1,+1) otherwise. This deduction does not discard balanced sectors.

The singleton's nonempty gates have current all of one sign. If only one singleton gate is occupied, it carries one or two blocks. For a single label the balanced projection above costs 2294 or 4588 at 3431, and 3182 or 6364 at 5063. Even the first number on each board, plus the remote c² and the axial reserve 64 or 75, exceeds N.

Otherwise both +1 gates belong to the singleton and only one paired gate has a nonzero current. Here s=2 and k=−2. The z-profile identity makes H_z(t)−H_z(t−1) equal to 2 except at that one label. The translated F_z profile has the same increments; even its minimum nonnegative total is at least 2c(c−1)/2. Then |H|=|F|+2c and adding S gives at least 2c(c+1) at B. This again exceeds the budget with the remote c². This proves the four-shape alternative. It leaves open both the case of additional shapes at B and the case of additional shapes at charged odd lifts.

Run the checks from this directory:

```sh
python3 three_hands.py | diff - THREE_HANDS.txt
python3 hand_control.py | diff - HAND_CONTROL.txt
```

The second check reconstructs both complete 143 tilings and verifies the full ordinary gate endpoint boundary point by point on ten and eleven nonempty banks, respectively. Their middle lifts use six shapes. The target-specific population constants are not imposed on these controls.
