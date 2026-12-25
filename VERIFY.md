# Reproduction

Run the checks in a clean checkout before rebuilding the PDF. The recorded runs used CPython 3.12.3 and NumPy 2.2.6. Use a Python 3.12 virtual environment because isolated mode excludes packages installed with `pip install --user`. From the repository root in a POSIX shell, run

```sh
python3.12 -m venv ../.venv-truncation
. ../.venv-truncation/bin/activate
python3 -m pip install numpy==2.2.6
python3 -IB -X utf8 verify.py
```

If the dependencies are already available in the active environment, run just the last command. Keep assertions enabled. The verifier checks `SHA256SUMS`, runs `check.py` with one OpenBLAS thread and compares its output with `results.txt`, allowing for line endings. Numerical libraries and platforms can affect rounding. The checks run offline and cover finite cases only.

## Optional PDF build

Run these commands in a separate working copy. Rebuilding overwrites `paper.pdf`. The distributed PDF was built with pdfTeX 1.40.25 (TeX Live 2023, Debian). Fonts and timestamps can change its checksum.

```sh
pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode paper.tex
pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode paper.tex
pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode paper.tex
```

## Lean boundary

Run `lean --version` and `lean Support.lean` with Lean 4.19.0 and its bundled Std only. See lean.txt for actual output including both `#print axioms` commands. The standard principles reported are propositional extensionality, classical choice and quotient soundness.

In the random-step lemma take α to be the block indices and D,E to be membership predicates of external supports. `cut R j` deletes the self index. `regroup` proves both directions of compatibility and uniqueness for distinct row and column, with self exclusions explicit. `once` proves injectivity of deletion for a fixed self-membership bit, used separately on each side of Cauchy–Schwarz. These are arbitrary predicates, so the statement includes every finite support size. The model does not assume existence of the reconstructed support. Substitution in expectations and the operator estimates are outside Support.lean. The separate finite-product development below verifies scalar centering and degree truncation.

## Independent finite checks

The script sums every pair of binary Walsh basis functions on four indices for all ordered off-diagonal pairs, for strict and stable masks. It compares the original average with the regrouped one including fresh labels using integers. The phase identities, spectrum and replicated masks use floating point with tolerances in the script. The replication tests include non-powers of two. They test identities, not asymptotic concentration or algorithmic rates.

The disk test visits one coordinate at a time with the changing gradient. For both methods it checks the stacked triangular identity, actual decrease and the imaginary-part estimate, including a large denominator and stable ties. It uses complex arithmetic for real planes.


## Finite products and projection decay

For Degree.lean use Lean 4.19.0 and a prebuilt mathlib at revision c44e0c8ee63ca166450922a373c7409c5d26b00b with its matching Lake dependencies. From a shell with their built library directories on LEAN_PATH run `lean -j2 Degree.lean`, or use `lake env lean -j2 /absolute/path/to/Degree.lean` in that prepared project. The first command was tested. The output degree.txt records the four axiom checks. Only the displayed individual modules are imported. The exact dependency revisions from the build manifest are listed in dependencies.txt. No package code or compiled artifacts are distributed.

* In Lemma 2 fix a scalar component and its self label. Take I as the other indices and K as the nonempty finite label type. The explicit kernel is the product of cardinality times equality indicator minus one on each selected coordinate. Dividing `piece` by |K| to the power |I| gives the centered component because every unselected variable is averaged. `expand` reconstructs the function, `parseval` equates sums of squared moduli before normalization, and `low_degree` kills large supports for sums of functions constant outside their indicated supports. Divide both sides of the energy identity by the squared normalization and by the number of configurations. Sum over components and average over the frozen self label to recover the paper's norm.
* For `barrier`, use the doubled product space viewed as real, D the nested degree projections, A the singular-value dilation, and P the top-pair projection on the tail event. The hypothesis `high` comes from the two singular vector equations. In `step`, u and v are the low part and next-degree part of A(D j x), already in their respective ranges, so projection fixes them. The hypothesis `last` follows by contractivity. The conclusion gives the geometric decay used before summing over one copy of the basis.
* These interfaces are connected on paper. The Lean files do not construct the product-space operator from the matrix, prove the rectangle norm bounds, identify its singular vectors, or deduce tail probabilities, moments or optimization rates.

The last block builds the complete multiplication operator in a binary Walsh basis with four components. It tests that blocks more than one degree apart vanish and that all six raising compressions for the operator and its adjoint are nonzero with norm at most one. The probability bound itself is proved using the projection argument.

The signed refinement uses the same abstract projection recurrence with a different low-degree bound. The test checks the entrywise pinching identity at every four-index binary configuration and tests the degree bands and six raising bounds for signed comparisons.
