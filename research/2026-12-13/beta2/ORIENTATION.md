# A separate divisibility law at each terminal orientation

Use the notation and component partition of [the component proof](FIBERS.md). Put $L=f+e$, $d=f-e$, $b=dL$. There is a common choice of terminal component for which the current law holds and, in addition,
$$
\boxed{\quad b\mid n_j(F)\quad\text{for every lower exponent }j.\quad}
$$
In particular every occupied lower exponent with zero current costs at least $\operatorname{lcm}(b,2q)$ tiles. This is at least $2b$ for odd $d$. The area law for an entire component alone does not give divisibility orientation by orientation.

## The refined factors

In $\mathbb Z/b\mathbb Z$ put $u=-e/f$. This is well defined since $\gcd(f,b)=1$, and $u^2=1$. Replace each factor of the free product in the component proof by
$$
C_{q_F}\times C_b,
$$
with $C_0=\mathbb Z$. Retain the first increment and assign the following second increments to a directed side of exponent $i+3m$ and sign $\sigma$ in component class $i\in\{0,1,2\}$ by the rule
$$
c\mapsto \sigma f u^m,\qquad
a\mapsto \sigma e u^m.
$$
Every $b$ side has zero second increment.

The two hands close by $f+eu=0$ and $e+fu=0$ in the residue ring. On an internal block of exponent $i+3m$, equality of the physical lengths gives $ef A_{\rm blk}+b B_{\rm blk}+f^2 C_{\rm blk}=0$. Therefore $e A_{\rm blk}+f C_{\rm blk}=0$ modulo $b$, exactly the needed condition for the second increments. All increments on the block still belong to one factor. The same integration and free product argument gives a tree of occupied component cosets.

Choose a nonroot terminal component $F$ of this refined tree. Translate both label coordinates so the attachment has value $(0,0)$. At any label different from this pair all $b$ edges of $F$ pair exactly with edges of the same hand and opposite sign, by the terminal pairing proof. In particular the first-coordinate argument for $q=q_F>0$, the current formulas and the population formula applies unchanged. Equivalently, this component is terminal after projection to the first coordinate because paths from the other occupied cosets to the root avoiding $F$ still avoid it, since each projected factor retains its component type.

## The second moment modulo b

Write $y$ for the second coordinate of the $b$ endpoints of a tile of $F$, and $\Delta$ for its second increment on the lower side. Its $\beta$ corner has second coordinate $y+\Delta$. For each fixed lower exponent $j$ the arcs $y\to y+\Delta$ have zero endpoint measure. As before the measure at $j$ minus the measure at $j-3$ vanishes by telescoping on the blocks, and the exponent support is finite.

Test this equality against $y^2$ in $\mathbb Z/b\mathbb Z$. Summing only over the tiles of lower exponent $j$ gives
$$
0=\sum\big((y+\Delta)^2-y^2\big)
 = 2\sum y\Delta+\sum \Delta^2.
$$
Every term in the first sum with $y\ne0$ cancels against the opposite half of its paired parallelogram, and terms with $y=0$ vanish. For both hands $\Delta^2=f^2$ modulo $b$ since $e^2=f^2$ and $u^2=1$ there. Thus $n_j(F)f^2=0$ in the ring. The claimed divisibility follows by coprimality.

The first moment gives a companion identity. Let $A_j,B_j$ be the sums of the common tile signs in hands $A,B$ of lower exponent $j$. Then
$$
f A_j+e B_j\equiv0\pmod b,\qquad A_j-B_j=qJ_j.
$$
In particular $B_j\equiv-fg_FJ_j\pmod d$. Combining the second moment with the current count gives
$$
d\mid g_F\big(g_FL|J_j|+2m_j\big),
$$
where $m_j$ is the nonnegative minimum in the component formula.
