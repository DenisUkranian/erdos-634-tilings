# Reproduce the checks

From the repository root, check the explicit 280-tile example and polynomial identities with Python 3.10 or later.

~~~sh
python3 -B paper/checks/verify.py
python3 -B paper/checks/verify_slices.py
python3 -B paper/checks/sextic.py
~~~

With [the Lean prerequisites](lean/#verification) installed, rebuild and replay both formal proofs.

~~~sh
bash lean/check.sh
~~~

The [proof index](lean/) links each theorem to its source and audit. Each [paper](paper/) has a standalone LaTeX source. Run pdfLaTeX twice on the corresponding file in the paper directory.

For previous experiments, use the [archived guide](https://github.com/DenisUkranian/erdos-634-tilings/blob/d5f1ec7bed4e368297166d347e19590dc2bb9b24/REPRODUCIBILITY.md) with the matching historical revision.
