# Scale two for the isosceles beta family

**Denis Paliy · AI-assisted manuscript · 13 December 2026**

Let $0<e<f$ be coprime, $a=ef$, $b=f^2-e^2$, $c=f^2$ and $P=3f^2-e^2$. Can the triangle $T_2(e,f)$ with sides $2fc,2fc,2eP$ be tiled by $4P$ triangles with sides $a,b,c$? We allow reflections and T-junctions. The angles opposite $a,b,c$ are $\alpha,\beta,\gamma$. The target angles are $3\alpha,\beta,\beta$.

**Partial solution.** The [consecutive-parameter proof](D_ONE.md) excludes every $e=f-1$ with $f\ge4$. Together with [Bonfioli's small cases](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/README.md#L200-L201) and the [44-tile construction](../../w-beta-caps/generate.py), this settles the entire line $e=f-1$. Exactly $(1,2)$ works on that line.

The [earlier band](../global/EXTERNAL.md#a-necessary-band-for-beta) and small cases leave the following range for the general question, before individual exclusions.

$$
f\ge5,\qquad f/3<e\le f-2,\qquad \gcd(e,f)=1.
$$

The universal statements here are manuscript proofs. They have received internal checks only. They have no Lean verification or independent external review. We use the stated external results, in particular Bonfioli's [corner-run alternative](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/paper/erdos634_primes_and_N200_v1.tex#L1336-L1349). We make no priority claim.

## Two geometric results

1. **Every tiling in the band contains a standard triangular grid of $f^2$ tiles.** Its location has at most $e+2$ possibilities after reflection. A grid away from the apex comes with a rectangular array of $2ej$ more tiles in a parallelogram and an exact exchange on its sloping boundary. Removing these tiles gives an [equivalent problem on smaller polygons](CORNER_BLOCK.md). The proof uses the [foot](CORNER.md), [shifted seam](SEAM.md) and [apex](APEX.md) arguments.
2. **For $e=f-1$, three forward steps suffice.** From the middle tile at the apex, follow edges of length $c$ on the two inner rays. The available height in these coordinates is $2fb<4c$. The [short-run argument](APEX.md) and its [reflected version](MIRROR.md) force a fourth step or a strip whose last required vertex lies outside the triangle. [Full proof](D_ONE.md). For $d=f-e$ the height in units of $c$ is $4d-2d^2/f$. The same three-step argument leaves room for more turns when $d\ge2$.

## Independent constraints for the remaining range

| Condition | Proof |
| --- | --- |
| Two independent internal length relations are necessary for $f>2$. | [Single-relation rigidity](RANK.md), [tree obstruction](TREE.md), [scalar obstruction and cycles](KZERO.md) |
| At least three blocks have different edge counts across the seam. At least four are needed when $e^2(4f-e)>2f^3$. | [Direction and position identities](DEFORMATION.md) |
| Each nonroot component has population divisible by $f^2-e^2$. Every nonzero terminal current costs at least $(f+e)^2$ tiles. | [Component tree](FIBERS.md) |
| A nonzero signed imbalance on a noncentral pair of orientation levels costs at least $f^2$ tiles. | [Row projection and moment identities](ROW_CUT.md) |
| Two walks from the apex to the feet can only meet at prescribed heights. | [Directed walks](DIRECTED_WALKS.md) |

The seam notes normalize lengths by $c$ and use $\eta=\exp(i\gamma)$. The row and component notes use integer lengths and $w=-\eta$. The same exponent gives the same unoriented line. Its positive orientation reverses at odd exponents. Letters for levels and signed counts are local to each proof.

## Effect on the count problem

A negative decision for one tile and target need not exclude the integer. We applied the consecutive-parameter result separately to the [frozen census](../global/census.txt). For $4\le f\le353$, the 350 counts $N=4(3f^2-(f-1)^2)\le10^6$ split as follows.

| Other possibilities in that census | Counts |
| --- | ---: |
| Already covered by a construction | 13 |
| Another undecided representation survives | 117 |
| This was the last surviving representation | 220 |

Subject to the classification inputs and the manuscript proof, the last row reduces the arithmetic residual from 54,145 to 53,925. The [list](impact.txt) includes previously known individual exclusions. It measures the change to this particular census. The earlier census and its default single-count test remain unchanged.

## Reproduce the finite checks

Use Python 3.10 or later in this directory.

```sh
python3 -B d_one.py
python3 -B corners.py
python3 -B row_cut.py
python3 -B components.py
python3 -B impact.py | diff -u impact.txt -
```

* [Local check](d_one.py) verifies the angular arithmetic, final polynomial identity and sample coordinate inequalities.
* [Polygon check](corners.py) checks the actual 44-tile example and 3,308 candidate removals for 205 coprime pairs through $f=31$. It checks the removed grids and areas. It does not assert that the remaining polygons tile.
* [Row replay](row_cut.py) and [component replay](components.py) use nine complete positive examples, including scales above two. They cover 8,830 tiles, 23 components and 14 terminal components.
* [Count replay](impact.py) compares forward row enumeration against divisor inversion for all 350 counts and checks the other families before classifying each one.
