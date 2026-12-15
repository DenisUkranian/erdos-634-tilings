# Lean proofs for Erdős 634

Both projects define [OrdinaryTiling](angles/EP634/Ordinary.lean) using closed convex hulls with nonempty interior, isometries of the Euclidean plane, exact union and pairwise disjoint interiors. The two copies of this definition are identical. The projects use the same module names for some different intermediate arguments, so build them separately.

| Question | Lean entry point | Audit |
| --- | --- | --- |
| Does any dissection exist for this count? | [Fan.erdos634](angles/EP634/FanFinal.lean) | [Angle statements](angles/logs/audit.log) |
| Which pairs of shapes occur? | [Fan.all_pairs and Fan.result](angles/EP634/FanFinal.lean) | [Angle replay](angles/logs/replay.log) |
| How many candidate pairs must be tested? | [Fan.representative_bound](angles/EP634/FanFinal.lean) | [Dependencies](angles/logs/dependencies.tsv) |
| What is the placement test for given sides? | [Code.fixed_shapes](angles/EP634/FixedShapes.lean) | [Angle statements](angles/logs/audit.log) |
| How does the integer test relate to the geometric problem? | [Structure.check_iff](bivariate/EP634/TwoGrid.lean) | [Integer statements](bivariate/logs/audit.log) |
| What follows from the bivariate reduction? | [Structure.classification](bivariate/EP634/Spectrum.lean) | [Integer replay](bivariate/logs/replay.log) · [Dependencies](bivariate/logs/dependencies.tsv) |

## Verification

From the repository root run the following with Bash 4+, Git, Python 3.10+, GNU coreutils and Lean 4.19.0 via elan. The first run needs network access for [Mathlib](https://github.com/leanprover-community/mathlib4/commit/c44e0c8ee63ca166450922a373c7409c5d26b00b) and the pinned dependencies.

~~~sh
bash lean/check.sh
~~~

Use a final argument of either *angles* or *bivariate* to run just that project. Set the environment variable EP634_JOBS to 2 to reduce parallelism. Each run checks the recorded source hashes, builds into an empty directory, audits the theorem statements and replays the logical declarations against the external dependencies using Lean's kernel. Generated compiler artifacts are excluded. The allowed axioms are propext, Classical.choice and Quot.sound.

| Project | Modules | Logical declarations | Named axiom queries |
| --- | ---: | ---: | ---: |
| [Angles](angles/) | 111 | 1,657 | 68 |
| [Bivariate](bivariate/) | 161 | 2,607 | 194 |

The projects share some proofs, so these counts overlap. Recorded output is under each project's *logs* directory. Fresh output goes to *verification*. To inspect the dependency paths without rebuilding, run

~~~sh
python3 lean/angles/trace.py EP634.Plane.Turn.balance
python3 lean/angles/trace.py EP634.Plane.no_closed_pack
python3 lean/bivariate/trace.py EP634.Structure.check_iff
~~~

The angle project uses classical finite sets of real roots. The integer project proves an equivalence with a Boolean test. Replaying the proofs does not enumerate every tiling or evaluate either test at arbitrary large inputs. See the [papers](../paper/) for the algorithms and their scope.
