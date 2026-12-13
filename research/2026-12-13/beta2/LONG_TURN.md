# A turn after a long bridge

Use [BAND.md](BAND.md) with the same definitions, allowing the allowance $n$ for extra $b$ edges to range over $0\le n<f$. Its run and strip lemmas are unchanged for $h\le e$. The extra edges are used only in the arithmetic of $wc+lb$ with $w<e$ and $l\le n<f$. Take $2e>f$. In particular this covers $e/f>1/\sqrt{2}$.

We study a turn under the hypotheses of BAND Section 3, but now permit
$$
1\le k<f,\qquad n+k<f.
$$
As before $h'\le e$, and in the initial $B_2$ case the supporting run along $A$ has length $m$ with $m+h'\le h\le e$ and start $(h,n)$. It has a final standard down cell supplying the initial $B_2$. The new up cell faces $B$ with horizontal direction $A$.

**Proposition.** Every first common endpoint whose opposite word contains an edge $a$ satisfies the local tests of the turn lemma, even when $k\ge e$. Indeed all $a$ edges in that word are $A_1$. The same holds for a word with no $a$ provided every maximal $C_1$ run in it has either width at most $e$ or a non-$b$ start opposite its transverse $b$. Thus a failure for a long bridge requires an opposite word on $b,c$ containing a reflected $C_1$ run of length at least $e+1$.

Here the local tests exclude a slant straddle, permit a controlled horizontal extension by at most $n+k$ steps, and give a fresh start with $(e,0)$ whenever the next row is supplied. Consequently the unrestricted turn lemma holds for $k=e$ with the new allowance range.

## 1. Inventory at the first common endpoint

Use $D,P,E=P+jbB$ as in BAND Section 3. In the absence of a common endpoint all needed transverse straddles are given. Suppose therefore the first common endpoint occurs with $1\le j\le h'$. On the opposite bank from $D$ the word starts with $B_1$ or $B_2$. Its counts for $(a,b,c)$ are
$$
(0,j,k)\quad\text{or}\quad(f,j,k-e).
$$
Indeed its $b$ count is $j$ modulo $f$ and at least $j$. After deletion of $j$ copies of $b$ a representation of $kc$ has no $b$ since $k<f$, and $2e>f$ gives at most one exchange of $ec$ for $fa$. A final $b$ is impossible because that would already give an earlier alignment, and the end of the $c$ bridge itself cannot align by short-$c$ arithmetic.

## 2. A reverse strip whose width can exceed $e$

Consider any maximal $C_2$ run in this word of width $r\le k$. We rule out the following configuration whenever it follows an initial block of $s$ letters $B_2$, with $s\le j$.

Every supplied transverse $b$ chain from the end $F$ toward $-A$ on the run's bank has its endpoints up to index $n+k$ straddled by the other horizontal bank.

Let $V=D+sbB$, so $F=V+rcB$. The full down-cell rule of Section 2 of APEX.md applies to the reversed run with steps $-cB,-bA$ since $r\le n+k<f$. Its terminal slant at $V$ is clamped by the line of the word. The resulting down cells give an edge $YV$ of type $B_1$ on the bank facing $+B$, where $Y=V-bA$, and a parallel chain $YZ$ of $r$ edges $c$ with $Z=F-bA$.

By the strip lemma at $D_s=V$, the horizontal cover on this bank ending at $V$ starts with $c$ and includes at most $n$ copies of $b$. In particular $YV$ has a preceding edge. Thus the far bank of $YZ$ is clamped at $Y$ by that edge and at $Z$ by the prescribed straddle. Its cover may contain $a$ since $r$ need not be below $e$. Nevertheless it has no $b$ since $r<f$, and ends with $C_2$ because the sector at $Z$ between $-B$ and $-A$ is $\alpha$.

Take just the final $C_2$ run on $YZ$. Its length $r'$ is at most $r$. Its end $Z$ already has the transverse step $FZ$ before it. Because at least one $b$ occurred on the horizontal cover we have $n\ge1$, so $1+r'\le n+k$. The prescribed straddles and the full down-cell rule apply to this reversed suffix. If it began internally on $YZ$, the resulting $\gamma$ at the beginning of the suffix would leave precisely $\alpha$ for the preceding tile there. No letter from $A_1,A_2,C_1$ offers that angle at its end. This contradicts maximality of the suffix. Hence $r'=r$, even when a different arithmetic cover of $rc$ was available.

At $Y$ the horizontal line prevents a slant overrun. The last down cell thus forces another horizontal $B_1$ immediately before $YV$ and provides a further parallel chain. Repeat with the same width $r$. After $i$ steps $i\le n$ and $i+r\le n+k$. There is always a preceding edge because the horizontal cover starts with $c$. After $n$ such edges the argument would force yet another one, impossible. This proves the exclusion.

## 3. Excluding $A_2$

Consider the prefix before the first $A_2$, or the entire word if none occurs. Every maximal $C_1$ run here starts after a letter whose ending angle is $\gamma$ or $\alpha$. Its $b$ thus has an $\alpha$ or $\beta$ neighbor across it, by the gaps $\beta$ or $\alpha+2\beta$. When any $a$ occurs in the full word, the total $c$ count is $k-e<e$, so the run lemma applies. Otherwise we use the stated hypothesis for the long $C_1$ runs, whereby the full down-cell rule applies on those longer than $e$. In particular, after any such maximal run ending internally the next start must be $\alpha$, hence $B_1$.

There can be no $C_2$ run with the prescribed transverse straddles of Section 2 in this prefix. Indeed choose the earliest. Its reverse has a standard terminal down cell, so only a preceding $B_2$ can supply the remaining $\alpha$ at the beginning of the run. The choice of the earliest run implies that this $B_2$ belongs to an initial $B_2$ block. A $B_2$ cannot follow $B_1$ or $A_1$ because of the two $\gamma$ angles. It cannot follow $C_1$ by the preceding paragraph. Following $C_2$ it would give a $\beta$ neighbor across the transverse $b$ of an earlier $C_2$ run, which gives precisely the prescribed straddles by purity. Section 2 now gives a contradiction.

Suppose the first $A_2$ exists. Its starting angle $\gamma$ rules out a preceding $B_1$ or $A_1$. It also rules out $C_1$ by the first paragraph, and $C_2$ because of the $\beta$ neighbor just excluded. Thus it follows $B_2$, which again must belong to an initial block of $s$ copies of $B_2$.

At $V=D_s$ this gives a gap of $\beta$ between the last $B_2$ and the $A_2$. The $B_2$ has a $c$ edge along $-A$ from $V$. The tile of angle $\beta$ starts the opposite horizontal cover there. By the strip lemma for the supporting run that cover contains only $b,c$. Hence this $\beta$ tile must use $c$ horizontally. The cover therefore ends in a run of $C_1$ read toward $+A$.

This final run has an admissible start of sufficient depth. Indeed the last wall in the strip lemma is the top of a suffix with standard down cells and depth at least $h-s+1$. If the final run starts the unextended cover, its start is a shift of that of the suffix and its depth is at least $h-s\ge m$. If it starts internally, its depth is $e$ by the preceding $C_2,B_1$ or $B_2$. In both cases its width is at most $m$. Its slant at $V$ must therefore have a matching $a$ since the line of the vertical word prevents an overrun. Yet immediately across this slant the $A_2$ uses its $b$ side. This contradiction rules out the first $A_2$.

## 4. Endpoint tests

Thus Section 3 applies to the entire word. A final $C_1$ or $C_2$ is treated exactly as at the end of BAND Section 3. In particular, for $C_2$ a horizontal overrun requires a clamped extension by at most $n+k$ edges $b$, since otherwise the prohibited chain of prescribed straddles would occur. A final $A_1$ gives two $\gamma$ angles at $E$, so no straight sector fits. When the next up cell and the current down cell are present, the new $b$ has an $\alpha$ or $\beta$ neighbor, since the terminal $\gamma$ forbids another $\gamma$ on that bank. Hence all required tests hold. $\square$

## 5. What a long exceptional $C_1$ would require

Suppose the word contains no $a$. Scan the maximal $C_1$ runs from the start. Take the first longer than $e$ which has a reflected pair at its initial $b$. All preceding $C_1$ runs satisfy the original terminal rule. Thus before this exceptional run no $C_2$ run can have a $\beta$ neighbor at its far $b$, by the same earliest-run proof of Section 3.

The exceptional run cannot follow $B_1$, where the gap is $\beta$. It cannot follow $C_2$, since at that junction the two $\alpha$ angles leave $\alpha+2\beta$, and an $\alpha$ neighbor at the new $b$ would force a $\beta$ neighbor at the old one. Therefore it follows an initial block $B_2^s$. Write $V=D_s$.

At $V$ the incoming $B_2$ gives $\alpha$, the long run gives $\alpha$, and its reflected neighbor gives $\alpha$. This leaves two $\beta$ angles before the incoming horizontal $c$ edge from the strip. As in Section 3 the horizontal cover ends with an admissible $C_1$ run of width at most $m$. The matching tile across its terminal slant must now be a reflection, since its angle at $V$ is the second $\beta$. In particular the strip's final horizontal run cannot have started with the prescribed left straddles of Section 2 of APEX.md.

This identifies a specific residual case for a longer bridge. In particular a bridge initially opposed by $B_1$ satisfies the unrestricted turn lemma up to $k<f$ whenever $2e>f$.
