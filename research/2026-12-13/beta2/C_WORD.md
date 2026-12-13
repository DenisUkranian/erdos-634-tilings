# Every edge on a c-starting leg has its beta corner toward the foot

Use the letter conventions of [APEX](APEX.md) in the direction from the apex to the foot. Suppose $f/3<e<f$ and $T_2(e,f)$ tiles. By [MIRROR_FULL](MIRROR_FULL.md), a leg starting with $c$ begins with $C_1^f$ and contains no $b$.

**Proposition.** Its word belongs to
$$
 C_1^f\{C_1,A_2\}^*.
$$
Thus every tile touching this leg by a side shows $\beta$ at the endpoint nearer the foot. The number of $A_2$ letters is $hf$ and the number of $C_1$ letters is $2f-he$, where $0\le h\le\lfloor f/e\rfloor$. In particular if $2e>f$, then either the whole leg is $C_1^{2f}$ or its prefix $C_1^q$ before the first $A_2$ has $f\le q\le 2f-e$ and exactly $f$ letters $A_2$ occur.

**Proof.** We repeatedly use the following consequence of [the full down-cell rule](APEX.md#2-a-local-run-lemma-with-either-bank-internal). A maximal $C_1$ run of length less than $f$ on this leg cannot have a $\beta$ neighbor across its initial $b$ side. Such a neighbor starts a non-$b$ edge and supplies the left straddles. At a nonterminal run the forced down cell at the last slant would require the next tile to start with $\alpha$, hence another $C_1$. At the foot the slant is on the exterior base, impossible by the same rule. Also, a maximal $C_2$ run of length less than $f$ cannot have a $\beta$ neighbor across its terminal $b$ side. Read it backwards and use the same argument, since the reversed leg still has no $b$ and such a run cannot reach the apex.

If an $A_1$ occurs, take the last one. It ends with $\gamma$ so it cannot reach the foot or be followed by $A_2$. The next tile must be $C_1$ or $C_2$. All subsequent $c$ runs are shorter than $f$, since the first $f$ letters already consume $fc$ and at least one $a$ is present. An immediately following $C_1$ run has a $\beta$ neighbor across its initial $b$ by the $\gamma,\alpha$ junction. This is impossible.

An immediately following $C_2$ run cannot be terminal, since it ends in $\alpha$. It is followed by $A_2$ or $C_1$. In the first case $\alpha,\gamma$ leave $\beta$ across the terminal $b$. In the second case $\alpha,\alpha$ leave $\alpha+2\beta$. This gap consists of one $\alpha$ and two $\beta$ corners, so at least one of the two $b$ sides has a $\beta$ neighbor. Both cases are impossible by the observation. This excludes $A_1$ altogether.

Now any $C_2$ run, even when no $a$ occurs, has length less than $f$ because it follows at least $f$ copies of $C_1$ and cannot reach the foot. A following $A_2$ or $C_1$ gives exactly the two contradictions just proved. Thus $C_2$ is also absent. Finally the leg length gives $e\#A+f\#C=2f^2$, proving the inventory by coprimality and $\#C\ge f$. $\square$
