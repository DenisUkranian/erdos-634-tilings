# Removing equality at the scale-four threshold

**Theorem.** Every tiled $\Omega_4$ satisfies $13v>24u$.

By [the refined band proof](DOUBLE_FOUR_SHARP.md) it remains to exclude equality, which by coprimality means $u=13$, $v=24$, $L=37$, $d=11$ and $R=37/11$.

## Refined labels

Use a separate cyclic factor of order $b=dL$ for each component in the tree proof. On the $a,c$ sides directed as $\epsilon w^{i+3n}$ in class $i$ use increments $-\epsilon u\mu^n,-\epsilon v\mu^n$ respectively, where $\mu=-v/u\bmod b$. The $b$ sides have increment zero. The equalities $\mu^2=1$, $u\mu=-v$ and $v\mu=-u$ ensure closure of both hands. Equality of lengths on a block ensures equality of the increments on its two banks. Indeed the lengths on the $a,c$ sides are $u^2,uv$ and $u$ is invertible modulo $b$. Modulo $L$ the first labels are recovered by dividing each local coordinate by $u$.

Build the tree for these refined labels. Formula (1) and zero endpoint measure at every lower exponent hold on this tree verbatim. In particular at a nonattachment label with no active descendants, the two signed hand counts at each $j$ vanish separately. The lower arcs there occur in pairs of opposite signs of the same hand.

All inequalities used in the band proof continue to hold when $p$ counts the **refined** active labels. For clarity, project each component's labels to the $L$ phases, retaining the same tree for computing the costs of the branches. There are at most $p$ active nonzero phases. A projected jump is the sum of the individual jumps there, by (1). Active labels projecting to zero are absorbed into the attachment phase.

* The interval bound (2) can only weaken when using $p$ in the denominator. In the capacity argument, an amount bounded by the sum of the contributions at a phase can be split among its active labels. This does not increase the sum of squares. An active label projecting to zero can be allotted zero.
* For the floor bounds, the sum of positive parts cannot increase by grouping labels or ignoring phase zero. In (7) each jump can be counted separately at its own phase, with coincident jumps allowed. If a label projects to zero, it can be omitted in the calculation. Equivalently it can be assigned zero jump before replacing the bounds by the nonnegative upper bounds used in (8), (9), (15) and (16).
* In the residue estimate for a cost-four branch with a single cost-two child, the argument giving $|E_i|\le3$ needs an extra observation when the active label projects to zero. If it does, the projected recurrence has no jump away from zero, so $D_0=k=2$ in (11). In this case the signed counts at projected zero include those at the child's attachment. For the starting component alone, all its signed counts come from projected zero, and it has zero current. Thus its quotient has the form $(1+x)\sum s_j x^j$ with $\sum |s_j|\le1$ as for a cost-two leaf. Adding the child's polynomial gives $|E_i|\le2$. If the child has zero polynomial its contribution vanishes. The cost-five and cost-two leaf estimates likewise apply unchanged, since a cost-three start with a sole active label projecting to zero would have cost at least $R>3$ by (2) with no projected cuts.

All reductions of the refined band proof are strict at $R=37/11$ except the all-small case $r=4$, $p=2$, $k=8$ in (8). We now show that equality there is impossible.

## The shortest interval

The equality in (8) forces both active labels to have $b_t=1/R$, and $H=0$ in (7). Indeed increasing either branch value to $1/R$ increases $H$ by half the increase, and the last step of (8) is strictly increasing in $H$ before setting $H=0$ since $p<r$. In particular neither label was omitted at phase zero. Equality in the two indicator integrals requires $S(y)$ to rise by one at each of
$$
y_1=(1+1/R)/8=6/L,\qquad y_2=(1+1/R)/4=12/L .
$$
Each label contributes $m_t=1$. The two projected phases are distinct. Thus the first positive jump of the reindexed counts in the last $6$ steps of the phase cycle has size $v$: the jump of $A(y)$ at $y_1$ is $(1+1/R)/2=v/L$. For a cost-two branch the two raw jumps of a nontrivial pair have the same sign and magnitudes $u,v$ at indices differing by three. After the odd-index reversal, only one exponent contributes here. Denote it by $j$.

The reindexed $\widetilde Q_0$ vanish separately at every exponent since $H=0$. The backward recurrence gives
$$
\sum_h \widetilde Q_{L-6}=6r-v=0
$$
where the sum is over lower exponents $h$. Each term vanishes. At exponents other than $j$ this gives $6|J_{F,h}|=0$, so the sole current has magnitude four. At $j$ the forward arcs from phase $L-6$ consist of the two different hands with counts $u,d$ in some order, all at one refined label. Indeed the two signed hand counts there have absolute values $u,d$ by the coefficients $-u,d,d,-u$ of the cost-two branch, and there are no backward arcs. At all other refined labels on that phase the signed counts vanish. The same concentration at a single refined label holds for arcs starting at phase zero, by absence of active labels there and vanishing of the backward counts.

## A mixed launch cannot cross the interval

Normalize the refined coordinate for exponent $j=i+3n$ by multiplying by $\mu^{-n}$, reversing its sign if the cyclic indexing was reversed. Forward steps are now $u,-v$. Translate the interval to phases $0,\ldots,\ell$ with $\ell=6$ and set the starting label to zero. The only outgoing arcs into the interval at the start are the mixed forward launch. There are no backward arcs from the far end. All arrivals there must have the same refined label: a label receiving an arc must also send an arc by zero endpoint measure, and only one label there sends any.

At intermediate labels the arcs occur in opposite pairs of the same hand. Each occupied label at phase $s$ is reachable along forward steps from the starting label, since one can repeatedly follow a backward step to the start and reverse the path geometrically. The same holds for the unique end label by its incoming arc from inside the interval. If such a forward path uses $x$ steps $u$ and $y$ steps $-v$, its label is $xu-yv=su-Ly$. Thus $y\bmod d$ is determined by the label. Since $0\le y\le s\le\ell<d$, both $x,y$ are uniquely determined. Every arc inside the interval changes just the corresponding coordinate by one in absolute value. This follows from the same uniqueness, including a backward arc by considering its geometric reverse.

Sum changes of $xy$ over all arcs inside this strip of phases. At intermediate labels opposite pairs give zero, and at the start each first step also gives zero. By conservation at internal labels the sum is the number of arrivals at the end times the product of its coordinates. That number is four, by the projected current. Hence one end coordinate vanishes. But summing changes of the two individual coordinates gives four times each end coordinate equal to the respective launch counts, both strictly positive. This is a contradiction. $\square$
