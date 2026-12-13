# Beta triangles at every scale

**Denis Paliy · AI-assisted manuscript · 13 December 2026**

Let $0<e<f$ be coprime and put $a=ef$, $b=f^2-e^2$, $c=f^2$, $P=3f^2-e^2$. Can the isosceles triangle $T_M(e,f)$ with legs $Mfc$ and base $MeP$ be tiled by $M^2P$ triangles of sides $a,b,c$? We allow reflections and T-junctions. Write $\alpha,\beta,\gamma$ for the angles opposite $a,b,c$. The target angles are $3\alpha,\beta,\beta$.

**Necessary scale.** The [height bound](HEIGHT_BOUND.md) for the [apex walk](BAND.md) gives
$$
\boxed{M(f^2-e^2)\ge f^2.}
$$
At the apex the middle tile starts a path of edges of length $c$ along the two inner rays. Each step advances the same distance toward the base. A local argument allows the path to turn repeatedly. Even if a T-junction shifts a row, the number of extra edges needed to recover a whole row is bounded by the steps already taken. The short runs force $e+1$ steps. In the range where there is room for fewer than $f$ steps, at most one run can be long. The longer strip and turn arguments force a further step even there.

Together with [the earlier band](../global/EXTERNAL.md#a-necessary-band-for-beta) and the known constructions, this gives the [order of the first feasible scale](SCALES.md). Write $\mu$ for that scale, $C$ for the least scale from which every integer scale works, and $x=f/\min(e,f-e)$. Then
$$
x/2+1/4<\mu\le C\le\lceil x\rceil+1,\qquad C\le2\mu+1.
$$

**Status.** These are manuscript proofs with internal checks. The geometric arguments have no Lean verification or independent external review. The apex bound uses only the local geometry and short-chain arithmetic in [APEX](APEX.md). Further deductions use the indicated prior results. We make no priority claim.

## What survives at scale two?

The [44-tile construction](../../w-beta-caps/generate.py) works at $(1,2)$. With [Bonfioli's small cases](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/README.md#L200-L201), the remaining range before individual exclusions is
$$
f\ge5,\qquad \frac f3<e,\qquad 2e^2<f(f-1),\qquad \gcd(e,f)=1 .
$$
In the subinterval $(\sqrt5-1)/2<e/f<1/\sqrt2$, [one of the two directions](AXIS.md) must accumulate $f$ steps. The [border argument](EXACT_HEIGHT.md) excludes the case in which only $f$ steps fit. The resulting bound $2b\ge f(f+1)$ is attained at $(1,2)$. The [consecutive case](D_ONE.md) also has a separate short proof. [An orientation bound](AXIS_CLUSTERS.md) limits the number of directions simultaneously available on this axis. The [signed descent](DESCENT.md) using those directions gives **$e/f<0.67094$**. The [extra cost of the continuation](MARGIN.md) improves this to **$50000e+11250<33547f$**. The [componentwise descent](SPLIT.md) sharpens this to **$5000e+1219<3353f$**. In particular $3e>2f$ requires $59f>8657$, hence $f\ge147$. At $f=147$ we would need $e\ge99$, which fails the bound. At $f=148$ only $e=99$ survives, giving $223{,}644$ tiles. For $f\ge149$ the bound $e/f<0.6706$ gives a larger count. Thus at least 223,644 tiles are necessary in this sector. The general scale-two question remains open.

**The first inner ray.** For $e/f>(\sqrt5-1)/2$, [the first-ray theorem](FIRST_RAY.md) forces $f$ edges of length $b$ before the $f$-th edge of length $c$. A [lower bound on the exterior component](ROOT_CURRENT.md) and [the new branch argument](ONE_RUN.md) reduce the [earlier list](RUN_COUNTS.md) to at most two runs of $b$. Above $2/3$ the prefix is **exactly** $C_1^m B_1^f$ up to the $f$-th $b$, with $1\le m\le\lfloor b/f\rfloor$. The [first turn](WINDOW.md) satisfies $m<0.052f$ or $|m-(f-e)|<0.052f$. The [signed cost check](split_check.py) verifies the rational bounds for both results. The [arithmetic check](one_run_check.py) tests the inequalities, including the root recurrence for small parameters.

The following intermediate arguments describe what a hypothetical counterexample in the excluded sector would have to look like. The [height proof](HEIGHT_BOUND.md) uses the short run and turn lemmas of [BAND](BAND.md), the [mirror rule](MIRROR_FULL.md) and the [long turn](LONG_TURN.md). It does not require the external small cases or the full leg classification.

* [A single long run](LONG_RUN.md) is forced if $2e^2>f^2$. It gives $2(f^2-e^2)\ge f(e+3)$ in this sector, removing [56 further counts](../global/winding.txt). The proof includes a [long turn](LONG_TURN.md). The [full second run](SECOND_TURN.md) also handles any length of the first run. A separate argument along [one ray](ONE_RAY.md) gives a [rectangular strip](RECTANGLE.md).
* [Both leg words](MIRROR_FULL.md) have forced initial runs of length $f$. Either the leg starts with $C_1^f$ and contains no $b$, or its entire word is $B_1^f A_1^{e-j} C_1^f A_2^j$ for $0\le j\le e$.
* A leg starting with $c$ uses [only $C_1$ and $A_2$](C_WORD.md). A first switch at index $f$ forces [a triangular grid on that leg](EXACT_RUN.md).
* [Throughout $2e>f$](SHIFT_ALL.md) both legs must start with $C_1^f$, extending [the earlier argument](BOTH_C.md). The forced triangular block must then occur at the apex.
* [Every tiling in the band contains a standard triangular grid of $f^2$ tiles](CORNER_BLOCK.md). After reflection there are at most $e+2$ positions. A shift also forces $2ej$ tiles in a parallelogram. The reduction uses the [foot](CORNER.md), [seam](SEAM.md), [apex](APEX.md) and [corner-run alternative](https://github.com/ElVec1o/erdos634_primes_and_N200/blob/3680042ed966dd9b1ad052950b1e971fb2236e95/paper/erdos634_primes_and_N200_v1.tex#L1336-L1349).

## Effect on the integer problem

A negative decision for one tile and target need not exclude the integer. The [comparison](band.txt) applies each rule separately to the same [earlier census stage](../global/census.txt) through $N=10^6$. The last column counts integers for which **all** surviving representations disappear. The rows are nested.

| Exclusion | Parameter records | Distinct counts touched | Counts losing their last option |
| --- | ---: | ---: | ---: |
| $e=f-1$, scale two | 350 | 350 | 220 |
| Apex bound, scale two | 7,627 | 7,294 | 3,833 |
| Apex bound, all scales | 12,715 | 12,353 | 5,736 |

The [single-count test](../global/criterion.py) and [census](../global/census.py) now include the apex bound. At that stage the residual decreases from 54,145 to 48,409. The [subsequent tests](../global/README.md#measuring-the-remaining-cases) reduce it to 36,150. Some counts were already known by other methods.

For the separate comparison by denominator, $4\le f\le2000$, the consecutive result excludes 1,997 pairs at scale two and the apex bound excludes 267,001. The [growth rates](SCALES.md) are linear and quadratic, respectively.

## Independent constraints

| Condition | Proof |
| --- | --- |
| Two independent internal length relations are necessary for $f>2$. | [Single-relation rigidity](RANK.md), [tree obstruction](TREE.md), [scalar obstruction and cycles](KZERO.md) |
| At least three blocks have different edge counts across the seam. At least four are needed when $e^2(4f-e)>2f^3$. | [Direction and position identities](DEFORMATION.md) |
| Every nonroot component costs a multiple of $b$ tiles. Any nonzero total current costs at least $(f+e)^2$ tiles even with descendants. | [Component tree](FIBERS.md), [branch argument](BRANCH.md) |
| In a terminal component of the refined tree the population at each lower exponent is divisible by $b$. If $3e>2f$ at scale two, neither central lower exponent $-1,-2$ can occur there. | [Second moment](ORIENTATION.md), [height walks](HEIGHT.md) |
| A nonzero signed imbalance on a noncentral pair of orientation levels costs at least $f^2$ tiles. | [Row projection](ROW_CUT.md) |
| Two walks from the apex to the feet can only meet at prescribed heights. | [Directed walks](DIRECTED_WALKS.md) |

The seam notes normalize lengths by $c$ and use $\eta=\exp(i\gamma)$. The row and component notes use integer lengths and $w=-\eta$. The same exponent gives the same unoriented line. Its positive orientation reverses at odd exponents.

## Reproduce the finite checks

Use Python 3.10 or later in this directory.

```sh
python3 -B d_one.py
python3 -B height_check.py
python3 -B descent_check.py
python3 -B corners.py
python3 -B row_cut.py
python3 -B components.py
python3 -B impact.py | diff -u impact.txt -
python3 -B band.py | diff -u band.txt -
```

* [Local arithmetic](band.py) checks the angular gaps, small bank inventories, scale bounds and pair totals. Forward enumeration and divisor inversion must give identical sets of representations at every affected count. Pass `--list` for the sorted exclusions.
* [The signed descent certificate](descent_check.py) uses integer and rational arithmetic over the full interval. The [area bound](AXIS_CLUSTERS.md) and [grid subtraction](AXIS_GRID.md) reduce the problem to fifteen directions.
* [Height checks](height_check.py) test the angle identities, all mixed inventories for 89 coprime pairs through $f=24$ with $2e>f$, and scale inequalities for all coprime pairs through $f=1500$.
* [Consecutive-case arithmetic](d_one.py) and the [earlier comparison](impact.py) retain the narrower controls.
* [Polygon check](corners.py) checks the actual 44-tile example and 3,308 candidate removals for 205 coprime pairs through $f=31$. It checks the removed grids and areas only.
* [Row replay](row_cut.py) and [component replay](components.py) use nine complete positive examples, covering 8,830 tiles, 23 components and 14 terminal components. All sampled nonroot components are terminal, all terminal lower indices are $-1$, and no nonzero branch polynomial occurs in these controls.
