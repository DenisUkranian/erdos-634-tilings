# The first turn lies in two short intervals

Assume a beta tiling at scale two with $r=e/f>2/3$. Put $d=f-e$ and use the [componentwise descent](SPLIT.md), with the first group defined by the axis reaching $f$ steps. The other axis has $t$ steps. The initial run on $R$ has length $m$ in $c$ edges.

**Theorem.** We have
$$
 1\le t<f/60,\qquad
 \boxed{m<0.052f\quad\text{or}\quad |m-d|<0.052f.}
$$
In the second interval the axis reaching $f$ must be $R$. More generally the total number of first-group steps from **any subset of its components** differs from one of $0,d,2d,3d,f$ by less than $0.052f$.

**Proof.** Let $u=1-r$, $\delta=3r-2=1-3u$. Then $0.329<u<1/3$, $\delta>0$, and the available cost after the first $f$ steps are charged is
$$
 D=1/9-4\delta/9-2\delta^2/9.
$$
In the notation of SPLIT the first group's coordinates are $x=n-1+uq$, $y=-rn+uq$. Its component parameters $n_i$ are zero or one and $q_i\ge0$ by Section 3 there. We have $n\le1$ by $|x-y|=(1+r)n-1$ for $n\ge2$ and the minimum price $0.09$.

If $n=0$, only $q=3$ survives. For $0\le q\le2$ the price is at least $0.278(1-2u)+0.18u>1/9$ by monotonicity, and for $q\ge4$ positive II alone costs at least $0.36u>1/9$. For $n=1$, negative II excludes $q=0$ and positive I excludes $q\ge3$.

Suppose $n=q=1$. The component $G$ with $n_i=1$ has $q_i=1$ since otherwise its negative II already costs $0.185r>1/9$. For its normalized number $z$ of prefix steps we have
$$
 x_G=1-z+u\ge u,\qquad -y_G=2r-1>1/3.
$$
It uses side index $2$, since $0.1795u+0.185/3>1/9$. It cannot be the initial component $F$, for then $z\le1-r^2$ and $0.1358(r^2+u)+0.185/3>1/9$. If it uses $-4$ as well, [Section 2 of SPLIT](SPLIT.md#2-when-one-component-uses-six-lower-indices) puts $F$ on the other axis and allows only positive corrections there. As in Section 3 of that proof this adds at least $0.09u$, and $(0.1358+0.09)u+0.185/3>1/9$. Hence $-4$ is absent and the negative II price alone exceeds $0.418/3>1/9$.

This leaves two possibilities. Write $B=\sum_i[-x_i]_+$ over the first group.

* If $(n,q)=(0,3)$ then $x=-\delta$, $y=1-\delta$. The sum of positive $x_i$ is $B-\delta$. Hence
  $$
  D\ge 1.278\,t/f+0.09(1-\delta)+0.278B+0.1358(B-\delta).
  $$
  Each $x_i=uq_i-z_i$, with $fz_i$ the component's step count. Every subsum of the $x_i$ has absolute value at most $B$.
* If $(n,q)=(1,2)$ then $x=2u$, $y=-\delta$. By [Section 3 of SPLIT](SPLIT.md#3-removing-the-cheapest-negative-type-ii), one component accounts for both parameters, pays at least $0.4\delta$ for negative II and has positive $x_i$. All other components have $x_i=-z_i$. Thus
  $$
  D\ge1.278\,t/f+2(0.1358)u+0.4\delta+0.4138B.
  $$
  At most $Bf$ steps lie outside that one component.

In both cases $1.278\,t/f+0.4138B\le1/9-0.09$, giving $t/f<1/60$ and $B<0.052$. The subsum assertion follows. By the [first-ray result](FIRST_RAY.md), the first run belongs to a single component and has $m/f\le1-r^2<5/9$. This rules out the windows around $2d,3d,f$ because $2u-0.052>5/9$. If $R$ is the other axis then $m\le t$. $\square$

The [rational checker](split_check.py) verifies the numerical inequalities using the same sign bounds as SPLIT. The structural argument still requires the geometric inputs in that proof.
