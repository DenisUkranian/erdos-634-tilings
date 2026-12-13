# Erdős 634: three research drafts (13 December 2026)

This directory records the **three uploaded manuscripts** from the research
conversation. They are preserved verbatim **as PDF-extracted searchable text**
under `*.extracted.txt`, with page breaks and the original PDF SHA-256.
These are not LaTeX source files. PDF text extraction can corrupt mathematical
display, especially superscripts and fractions; refer to the uploaded PDFs
before citing any exact formula.

| Manuscript | PDF SHA-256 | PDF bytes | Pages |
|---|---|---:|---:|
| `EP634_Criterion`: An arithmetic test for all triangle dissection counts | `da0736e2b8d7624efd9395b7991b1d3a401c032a5fd552b3300aa1158929e783` | 403925 | 16 |
| `EP634_Classification`: Primitive bases and a quadratic parametrization of triangle counts (also includes Criterion and Semigroups) | `18df376f86cb4a166d6f1fdb8a90a3d64ede000a8f5f1819d42cfa9de08a9792` | 945444 | 30 |
| `EP634_Semigroups`: Scale semigroups and an arithmetic parametrization of triangle counts | `cfd01d60958b2a9a266e57aa2fc46f8c1aa4ba4220360b93e2326e4224da9cc9` | 359422 | 9 |

The manuscripts are AI-assisted **research drafts**. Some results depend on
earlier manuscript claims and external geometric classification theorems. The
digit criterion, geometric soundness/completeness, effective bases, and the
semigroup construction are not yet kernel-verified in their entirety.

The Lean package is in [`../../../formal/`](../../../formal/). See
[`CLAIMS.md`](CLAIMS.md) for a step-by-step obligation ledger.

**Do not interpret inclusion here or a green GitHub check as an externally
reviewed solution of the original Erdős Problem 634.**
