# Triangle tilings, 19 November 2026

[Original note with the verification instructions](https://github.com/DenisUkranian/erdos-634-tilings/blob/f431f4af3a4d2742df511f2a7c2fff07b195bb7e/research/2026-11-19/README.md) · [Supplement including the 280-tile construction](https://github.com/DenisUkranian/erdos-634-tilings/blob/a837eb58e837132734342a53b889aade5cad723b/research/2026-11-19/README.md) · [Current results](../../README.md)

The [280-tile dissection](positive280/README.md) uses tiles with sides 5, 6 and 9. The two checks use the [same exact coordinates](positive280/tiling_280.csv). The [fixed-tile theorem](structural/FIXED_SHAPES.md) treats the separate question of which counts occur when the tile shape is prescribed.

For the numerical census, consult the [later correction](https://github.com/DenisUkranian/erdos-634-tilings/commit/7b18a4472be31f7a5521b139ceadc5cb43772e58) alongside the dated records.

## Paliy's September result and Beeson's November revision

The [two-piece note](../../docs/two-piece-construction.md) constructs the 322- and 897-tile examples. The [historical comparison with Beeson](https://github.com/DenisUkranian/erdos-634-tilings/blob/f431f4af3a4d2742df511f2a7c2fff07b195bb7e/research/2026-11-19/README.md#paliys-september-result-and-beesons-november-revision) records the statements and scope of the November revision.

## Reproduction

Run these from the repository root for the 280-tile example.

~~~sh
python3 research/2026-11-19/positive280/verify.py
python3 research/2026-11-19/positive280/verify_slices.py
~~~

The [full November checks](https://github.com/DenisUkranian/erdos-634-tilings/tree/f431f4af3a4d2742df511f2a7c2fff07b195bb7e/research/2026-11-19) use the files at that revision. The [citation index](../../STATUS.md) links the other dated notes.
