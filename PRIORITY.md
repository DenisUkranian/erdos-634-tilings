# Earlier work and credits

[Erdős Problem 634](https://www.erdosproblems.com/634) allows both the outer triangle and the tile to vary. The [two preprints](paper/) give finite criteria and bounds on the shapes. They are available for independent review. No priority for decidability or community acceptance is claimed.

## Context

- Michael Beeson, [Tilings of an Isosceles Triangle](https://arxiv.org/abs/1206.1974), §14, p. 62, observes that a finite search should suffice in principle and discusses the cost of placements. That passage gives no specification of a general placement algorithm. Section 10 of the angle paper also explains the direct implication of real quantifier elimination.
- Michael Beeson, Miklós Laczkovich and Yan X. Zhang, [Solution of Erdős Problem 633](https://arxiv.org/abs/2604.03609), address the related question of which fixed triangles allow only square counts.
- The [280-tile example](paper/checks/tiling_280.csv) concerns [Beeson's §14.3](https://arxiv.org/html/1206.2229v6#S14.SS3). Denis Paliy's [original construction notes](https://github.com/DenisUkranian/erdos-634-tilings/blob/a837eb58e837132734342a53b889aade5cad723b/research/2026-11-19/positive280/README.md) describe the search and credit Vico Bonfioli's work on the related square class. Both verification programs and the coordinates are preserved here.

## What changed

The [December 13 manuscript](https://github.com/DenisUkranian/erdos-634-tilings/blob/d5f1ec7bed4e368297166d347e19590dc2bb9b24/research/2026-12-13/global/INFINITE.md) addressed infinite tile families and gave a cubic shape bound away from them. The [angle paper](paper/EP634_Angle_Classification.pdf) bounds the **pairs** to test by a quadratic function, including the finite remainder at exceptional counts. Its proof derives the angle patterns from vertex counts. The [bivariate paper](paper/EP634_Bivariate.pdf) gives an integer test. Both proofs use the same geometric foundation, so the two kernel replays are complementary checks.

## Archive

The [previous research tree](https://github.com/DenisUkranian/erdos-634-tilings/tree/d5f1ec7bed4e368297166d347e19590dc2bb9b24) is preserved on [the archive branch](https://github.com/DenisUkranian/erdos-634-tilings/tree/archive/research-before-lean-20261215). Its [results index](https://github.com/DenisUkranian/erdos-634-tilings/blob/d5f1ec7bed4e368297166d347e19590dc2bb9b24/RESULTS_INDEX.md) covers earlier constructions, exclusions and exploratory work. For the census, also see the [separate correction](https://github.com/DenisUkranian/erdos-634-tilings/commit/7b18a4472be31f7a5521b139ceadc5cb43772e58). The current [Lean verification](lean/#verification) covers the two main projects only.

[AI assistance](AI_USAGE_DISCLOSURE.md) · [Citation](CITATION.cff) · [Software license](LICENSE) · [Documentation license](LICENSE-DOCUMENTATION.md)
