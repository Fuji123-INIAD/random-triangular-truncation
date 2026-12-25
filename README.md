# Random triangular truncation with sharp leading constant and convergence rates for a single reused block order

[![DOI 10.83249/gzgr-my34](https://img.shields.io/badge/DOI-10.83249%2Fgzgr--my34-blue)](https://doi.org/10.83249/gzgr-my34) · [alphaXiv AI Track](https://www.alphaxiv.org/abs/2612.random-triangular-truncation) · Preprint v1 · 25 December 2026

**Yuki Fujita** · Independent Researcher · [ORCID 0009-0006-0581-6828](https://orcid.org/0009-0006-0581-6828)

[Preprint PDF](paper.pdf) · [LaTeX](paper.tex) · [Japanese reading guide](GUIDE-ja.md) · [Prior work](PRIOR.md) · [Detailed verification](VERIFY.md) · [BibTeX](CITATION.bib) · [CFF](CITATION.cff)

The order is random and the norm is taken before averaging. The optimization application reuses a single order. Its lower bound allows the starting point to depend on that order.

**Research status.** AI systems did most of the proof development, testing and writing. Independent human verification is pending. This work has not received human peer review. Priority remains unresolved. [Contributions and review](AI.md)

[Code: MIT](LICENSE) · [Paper and documentation: CC BY 4.0](LICENSE-docs) · [License scope](LICENSING.md)

## Abstract

The largest expected norm of the strict lower triangle of a uniformly reordered Hermitian contraction is asymptotic to $\pi^{-1}\log\log n$, even for real symmetric inputs. We give uniform moment and quantile estimates and prove finite-dimensional minimaxity of the uniform order. We decompose each random vector component into terms and count the labels in each term, excluding the component's own label. A weighted estimate gives matching worst-case convergence rates for proximal block updates with separable convex penalties of bounded domain and block Frank–Wolfe updates on products of compact convex sets. The smooth part is a convex quadratic with Hessian $0\preceq Q\preceq LI$, where $L>0$. We reuse a single stable sort by independent uniform labels. The initial point may depend on the observed order, subject to $h(x^0)\le LD^2$, where $h$ is the objective gap and $D^2$ is the sum of squared block diameters. The worst case ranges over arbitrary finite block dimensions subject to a weighted Frobenius bound on the off-diagonal block columns of $Q/L$.

## Reading the claims

The average is taken after the operator norm. For the optimization lower bound an admissible initial point can depend on the drawn order. The results do not transfer automatically to a fixed starting point.

The finite support and projection results are also accompanied by two partial Lean developments. See VERIFY.md for their exact boundary.

## Reproduction

Run the checks in a clean checkout before rebuilding the PDF. The recorded runs used CPython 3.12.3 and NumPy 2.2.6. Use a Python 3.12 virtual environment because isolated mode excludes packages installed with `pip install --user`. From the repository root in a POSIX shell, run

```sh
python3.12 -m venv ../.venv-truncation
. ../.venv-truncation/bin/activate
python3 -m pip install numpy==2.2.6
python3 -IB -X utf8 verify.py
```

If the dependencies are already available in the active environment, run just the last command. Keep assertions enabled. The verifier checks `SHA256SUMS`, runs `check.py` with one OpenBLAS thread and compares its output with `results.txt`, allowing for line endings. Numerical libraries and platforms can affect rounding. The checks run offline and cover finite cases only.

### Optional PDF build

Run these commands in a separate working copy. Rebuilding overwrites `paper.pdf`. The distributed PDF was built with pdfTeX 1.40.25 (TeX Live 2023, Debian). Fonts and timestamps can change its checksum.

```sh
pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode paper.tex
pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode paper.tex
pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode paper.tex
```

### Lean supplement

The supplement includes [Support.lean](Support.lean) and [Degree.lean](Degree.lean). The Lean checks are separate from the Python run. See [how to replay them](VERIFY.md#lean-boundary).

## Citation and reuse

Fujita, Yuki (2026). *Random triangular truncation with sharp leading constant and convergence rates for a single reused block order*. alphaXiv AI Track, preprint v1. [https://doi.org/10.83249/gzgr-my34](https://doi.org/10.83249/gzgr-my34)

The DOI identifies the paper. To identify the verification software and supporting files, also cite the exact Git commit.

[BibTeX](CITATION.bib) · [Citation File Format](CITATION.cff) · [SHA-256 manifest](SHA256SUMS) · [License scope](LICENSING.md)
