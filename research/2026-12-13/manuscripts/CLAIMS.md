# Proof-obligation ledger for the three uploaded manuscripts

Every row below is a proposed bridge between the cited mathematical
assertion and its future fully typed Lean formulation. "Pending" means
**not proved**, even if some underlying arithmetic is checked independently.

| ID | Document / section | Obligation | Status |
|---|---|---|---|
| C1 | Criterion §1 | Actual dissection ⇒ connected port certificate, including T-junctions | Pending: geometry |
| C2 | Criterion §1 | Port certificate + positive side/angle solution ⇒ geometric dissection and disjoint coverage | Partial Lean: an exact unit interior-indicator identity on a dense set *off seams* now implies genuine triangular tiling (given explicitly stated simplex-regularity and interior-identification hypotheses); the port-to-winding implication remains unproved |
| C3 | Criterion §2.1–2.3 | Exact elimination of side and angle variables by rational kernels, seven charts and cyclotomic test | Partial Lean: strict triangle gap variables and four dictionary soundness; converses, rational kernels and cyclotomic test pending |
| C4 | Criterion §3.1–3.3 | Dyck-word matching gives spherical, connected port maps and conversely | Partial Lean: finite P/Q bracket parser, N=2 involution and cycle witnesses; general map-to-word equivalence pending |
| C5 | Criterion §3.4–3.5 | Complementary base-96 exponents agree iff letters/words agree | Partial Lean: exact word-overlap and polynomial coefficient equality proved; recurrence correctness remains unproved |
| C6 | Criterion Theorem 1 | Positive coefficient digit iff N is a triangle count | Pending: requires C1–C5 |
| C7 | Criterion Theorem 2, §4 | Weighted planar separator and $2^{O(\sqrt N)}$ state enumeration | Pending: geometry and algorithm |
| A1 | Classification §1 | Finite coefficient families and square-class closure exhaust admissible N | Partial Lean: generic primitive square descent; completeness of geometric families pending |
| A2 | Classification §2 | All large enough multipliers succeed with $h(d)=\lfloor3(d+1)/2\rfloor$ | Pending: constructions |
| A3 | Classification §2 | $g_d(r)=r+h\lfloor1/(1+C_{dr^2})\rfloor$ selects r or r+h | Lean verified zero/nonzero switch, conditional correctness of C not proved |
| A4 | Classification §2 | Every valid N belongs to one progression $d(g_d(r)+kh)^2$ | Conditional Lean reduction checked; depends on unproved C6,A1,A2 |
| A5 | Classification §3 | Primitive bases are canonical and irredundant | Pending: number theory |
| A6 | Classification §4 | Large-prime forbidden interval and asymptotically sharp cutoff | Pending: number theory and geometric bounds |
| S1 | Semigroups §2 | For each geometric family the scale set is closed under addition and contains every $t≥H$ | Pending: geometry/external hypotheses |
| S2 | Semigroups §2 | Apéry generators $H$ and $r$ or $r+H$, with residue progressions | Arithmetic Lean including finite induction generator completeness, conditional on prefix-additivity; geometric additivity still pending |
| S3 | Semigroups §3–4 | Connected exponential quotient removes disconnected components | Pending: formal combinatorics |
| S4 | Semigroups §3–4 | Constant-term positivity iff actual tiling | Pending: C2 and coefficient enumeration |
| S5 | Semigroups §5 | Signed radix encoding with exact constant-term extraction | Pending: integer arithmetic |

No `axiom`, `sorry`, `admit`, or conditional hypothesis describing an
unproved geometric bridge is permitted to masquerade as the entire theorem.
Conditional statements must state every geometric input explicitly.

The PDFs are **not** reproduced byte-for-byte in this GitHub tree; these are
searchable extracted-text copies with original hashes. Recheck mathematical
expressions against the originals.
