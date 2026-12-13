# The borderline height $D=f$

Use [AXIS](AXIS.md) with scale two and $(\sqrt5-1)/2<e/f<1/\sqrt2$. We show that
$$
 D=\lfloor 2b/f\rfloor\ne f.
$$
Suppose otherwise. Let the apex rays be $L,R,S,K$ in order, with the middle tile using $cR,bS$. Use angles $R=0,S=\alpha,L=-\alpha$. By AXIS the middle bank on $R$ starts with $C_1^f$. Write $X=fcR$.

Let $H$ denote the sum of the coordinates in the basis $R,S$. For a unit direction of angle $\phi$ this is $\cos(\phi-\alpha/2)/\cos(\alpha/2)$. In particular
$$
 H(R)=H(S)=1,\qquad H(L)=b/c,\qquad 0<2fb-H(X)<c.
$$
By [the leg theorem](SHIFT_ALL.md) the leg on $L$ starts with $c$. Put $d=f-e$.

In this case [APEX](APEX.md) gives the standard grid of width $f$ along $bR$ on the lower bank. Put $Q=fbR$. The upper $C_1^f$ bank straddles $Q$ since $b/f$ is nonintegral. The lower bank arrives at $Q$ with $\gamma$, and the chord from $Q$ to $fcL$ has length $fa=ec$.

The first lower letter after $Q$ cannot be $A_1$. Indeed its $\beta$ leaves $\alpha$ beside the chord. The whole opposite cover of the chord must then be pure $c$, starting with $C_1$ whose $b$ is opposed by the $c$ of the proposed $A_1$. As in [ONE_RAY, the alignment test](ONE_RAY.md#a-forced-alignment-test), the full down-cell rule propagates to the exterior, where $\beta,\beta,\gamma$ cannot fit in the leg half-plane. Nor can the first letter be $A_2$ or $B_2$, by the two $\gamma$ angles.

For $d\ge2$ we also exclude a lower-bank prefix $B_1A_1$ after $Q$. In this case the first $B_1$ uses $cL$ toward $V=Q+cL$ and its slant from $Q'=Q+bR$ to $V$ has an $\alpha$ neighbor at $Q'$, hence a non-$a$ start opposite. It therefore requires a straddle on that slant at $V$. At $Q$ the chord cover starts with $\beta$. If the cover is pure $c$, this $\beta$ tile uses $a$ opposite $QV$. Then $V$ is straddled on $QV$ by purity of $c$ for one step, impossible.

If the chord cover is pure $a$, its initial $\beta$ makes the entire cover standard $A_1$ since two $\gamma$ angles cannot meet in a half-plane. As in [APEX, Section 4](APEX.md#4-the-apex-columns), these down cells and the intervening $\alpha$ angles give all the next up cells along the chord. In detail, put $u=bR,v=cL$. At $(f-i)u+iv$ for $1\le i<f$, the intervening $\alpha$ must use $c$ along the old column of index $f-i$, since that column is connected by the down cell and property 3 of APEX excludes $b$ there. At the leg the remaining $\alpha$ also uses $c$ because the leg has no $b$. With the given $B_1$ at $Q$ these up cells extend $Q'V$ to the whole chord from $Q'$ to $(f+1)cL$ of length $(f+1)a$. The proposed $A_1$ at $Q'$ clamps this chord and forces the first $\alpha$ on its opposite bank.

The cover of $(f+1)a$ has no $b$ when $f+1<2f-e$ and it begins with a non-$a$ letter. Indeed write its inventory as $A,B,C$, where $B=lf$. The identity
$$
 (f+1-A+le)e=f(lf+C)
$$
gives $lf+C=he$ and $f+1=A+hf-le$. If $l\ge1$, then $h\ge l+1$ and $f+1\ge f+l(f-e)$. Thus $l=0$ for $d>1$. The chord must have inventory $c^e a$. Its first $C_1$ has a non-$b$ opponent across the $b$ from the proposed $A_1$. The full down-cell rule forces another $\alpha$ start after each initial $C_1$, impossible in this inventory. This excludes $B_1A_1$.

At $X$ a common endpoint on $R$ would require after $Q$ a whole cover of $ea$, pure $a$, impossible by the first-letter test. Thus the lower bank straddles $X$. The next upper letter on $R$ cannot start with $\alpha$, since it would require $X+cR$ or $X+cS$. Its length must therefore be $a$ or $b$. For $d=1$ the given interval forces $(e,f)=(2,3)$ and the residual height $3$ is already smaller than either edge. Hence $d\ge2$. Neither $X+aR$ nor $X+bR$ can be on the base: the first equality would force $e\mid f^2$ and the second $f\mid b$. A common endpoint at $X+aR$ would give the pure cover of $(e+1)a$ after $Q$. A common endpoint at $X+bR$ gives a cover of $ea+b$, necessarily one $b$ and $e$ copies of $a$ by reduction modulo $f$ and short-$a$ purity. It must therefore start with the excluded $B_1A_1$ or an excluded $a$. In either case a straddle along $R$ forces yet another upper letter. Since $2\min(a,b)>c$, this exceeds the available height. $\square$

## Consequence for every coprime pair

A tiling at scale two requires
$$
\boxed{2(f^2-e^2)\ge f(f+1).}
$$
Indeed [the height bound](HEIGHT_BOUND.md) gives $D\ge f$. Equality at $D=f$ would imply $0<f^2-2e^2<f$. For $f\ge5$ this gives $e/f>\sqrt{2/5}>(\sqrt5-1)/2$. For $f=2,3,4$ the only pair in the strip is $(2,3)$, also covered above. This proves the inequality. Equality in the boxed inequality requires $f\mid 2$ by coprimality, and $(1,2)$ attains it by the [44-tile construction](../../w-beta-caps/generate.py).
