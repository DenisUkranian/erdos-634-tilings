# The order of the first feasible beta scale

For coprime $0<e<f$, write $d=f-e$, $b=f^2-e^2$. Keep both the tile and the shape of the isosceles beta target fixed. Vary only the integer scale $M$, so the legs have length $Mf^3$. Write $\mu$ for the first positive scale that works and $C$ for the first scale from which **every** integer scale works. The two quantities exist by the [known construction](../../2026-11-19/next/global/NORM_ROTATION.md#a-constructive-implication-for-every-integer-represented-by-the-norm).

**Theorem.** Put $x=f/\min(e,d)$. Uniformly in both parameters,
$$
\boxed{\quad \frac{x}{2}-\frac13<\mu\le C\le \lceil x\rceil+1,\qquad C\le2\mu+2.\quad}
$$
Consequently both $\mu$ and $C$ are $\Theta(f/\min(e,f-e))$. No assertion that there are no gaps between them is needed.

More precisely, set
$$
L=\max\left\{2,\left\lceil\frac{f+e}{2e}\right\rceil,
\left\lceil\frac{f(e+1)}{b}\right\rceil\right\},
\qquad
U=\min\left\{f,\max\left\{\left\lceil\frac fe\right\rceil,
1+\left\lceil\frac fd\right\rceil\right\}\right\}.
$$
Then $L\le\mu\le C\le U$. In particular if scale $M$ is feasible, then every integer scale at least $2M+2$ is feasible.

**Proof.** The [scale-one exclusion](../../2026-11-19/continuation/RESULTS.md), [Bonfioli's lower band](../global/EXTERNAL.md#a-necessary-band-for-beta) and [the apex walk](BAND.md) give the three lower bounds. The ceiling in the third one comes from $Mb\ge f(e+1)$. The upper bounds use the [all-parameter construction at every scale at least $f$](../../updates-2026-10-10/w-beta/UNRESTRICTED_CONSTRUCTION.md) and the [construction window](../../2026-11-19/next/global/NORM_ROTATION.md) given by $Me\ge f$, $(M-1)d\ge f$.

When $e\le d$, the lower band gives $\mu\ge (x+1)/2$. Otherwise $x=f/d>2$ and the apex bound gives
$$
\mu>\frac{fe}{d(f+e)}
=\frac{x(x-1)}{2x-1}
=\frac x2-\frac14-\frac{1}{4(2x-1)}
>\frac x2-\frac13 .
$$
In both cases $x<2\mu+1$, so $U\le\lceil x\rceil+1\le2\mu+2$. This proves the theorem. $\square$

## How many scale-two pairs does the apex bound remove?

Write $\rho=(\sqrt{17}-1)/4$. For each $f$, rejection at scale two is equivalent to
$$
e>\frac{\sqrt{17f^2-8f}-f}{4}=\rho f+O(1).
$$
For $4\le f\le F$ this excludes
$$
\frac{3(1-\rho)}{\pi^2}F^2+O(F\log F)
$$
coprime pairs. Indeed changing the cutoff to $\rho f$ changes only $O(F)$ pairs. In the triangle $0<f\le F$, $\rho f<e<f$, the number with both coordinates divisible by $m$ is $(1-\rho)F^2/(2m^2)+O(F/m)$. Sum with the Möbius weights for $m\le F$ and use $\sum_{m\ge1}\mu_{\rm Mob}(m)/m^2=6/\pi^2$. The previous consecutive result removed $F-3$ pairs. Thus the ratio of the two coverage counts grows without bound. This comparison is for parameter pairs. See [the integer comparison](band.txt) for the different question of eliminating every representation of a given integer.
