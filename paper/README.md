# Erdős 634 · Preprints

| Paper | Main result | Sources |
| --- | --- | --- |
| [Deciding congruent triangle dissections with a quadratic list of shape pairs](EP634_Angle_Classification.pdf) | A decision procedure with two continuous families and a finite list of at most $58\,387+1\,025(N+1)^2$ pairs before the placement test | [TeX](EP634_Angle_Classification.tex) · [Lean](../lean/angles/EP634/FanFinal.lean) |
| [Congruent triangle dissections via bivariate polynomials](EP634_Bivariate.pdf) | A criterion for each count using integer polynomials in two variables, with a bounded integer test | [TeX](EP634_Bivariate.tex) · [Lean](../lean/bivariate/EP634/Spectrum.lean) |

The papers share the geometric definition and a test for a prescribed pair. The first derives its list from angles and exterior sides. Version 6 uses the standard tile angles $\alpha,\beta,\gamma$ opposite $a,b,c$ and the Group 1 and Group 2 angle relations from the paper on problem 633. The second constructs a family of polynomials and tests for the existence of a real zero. The two formulations have separate [Lean projects](../lean/).

The [citation index](../STATUS.md) also links the historical manuscripts on the two-piece construction and prime counts.

## The 280-tile example

[![A dissection of the triangle with sides 90, 90, 140](tiling_280.svg)](checks/tiling_280.csv)

A row of the [coordinate file](checks/tiling_280.csv) lists the three counterclockwise vertices of a tile. A stored point $(x,y)$ represents $(x/81,\sqrt{2}\,y/81)$. The outer vertices in stored coordinates are $(0,0)$, $(11340,0)$ and $(5670,3240)$.

Run these checks from the repository root with Python 3.10 or later. They use only the standard library.

~~~sh
python3 paper/checks/verify.py
python3 paper/checks/verify_slices.py
python3 paper/checks/sextic.py
~~~

The first two scripts verify the dissection by separation and by vertical slices. The third checks the 14 polynomial formulas and sample roots from the angle paper. Its example at 2875 shows why a single side equation requires additional placement checks. These Python checks are separate from the Lean proofs.

Denis Paliy · 15 December 2026 · AI-assisted preprints for independent review
