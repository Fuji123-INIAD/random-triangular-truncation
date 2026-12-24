# Random triangular truncation with sharp leading constant and convergence rates for a single reused block order

**Yuki Fujita** · Independent Researcher · [ORCID 0009-0006-0581-6828](https://orcid.org/0009-0006-0581-6828) · Preprint, December 2026

[Preprint PDF](paper.pdf) · [LaTeX](paper.tex) · [Japanese reading guide](GUIDE-ja.md) · [Prior work](PRIOR.md) · [Detailed verification](VERIFY.md)

The order is random and the norm is taken before averaging. The optimization application reuses a single order. Its lower bound allows the starting point to depend on that order.

**Research status.** AI systems did most of the proof development, testing and writing. Independent human verification is pending. This work has not received human peer review. Priority remains unresolved. [Contributions and review](AI.md)

[Code: MIT](LICENSE) · [Paper and documentation: CC BY 4.0](LICENSE-docs) · [License scope](LICENSING.md)

## Abstract

The largest expected norm of the strict lower triangle of a uniformly reordered Hermitian contraction is asymptotic to $\pi^{-1}\log\log n$, even for real symmetric inputs. We give uniform moment and quantile estimates and prove finite-dimensional minimaxity of the uniform order. We decompose each random vector component into terms and count the labels in each term, excluding the component's own label. A weighted estimate gives matching worst-case convergence rates for proximal block updates with separable convex penalties of bounded domain and block Frank–Wolfe updates on products of compact convex sets. The smooth part is a convex quadratic with Hessian $0\preceq Q\preceq LI$, where $L>0$. We reuse a single stable sort by independent uniform labels. The initial point may depend on the observed order, subject to $h(x^0)\le LD^2$, where $h$ is the objective gap and $D^2$ is the sum of squared block diameters. The worst case ranges over arbitrary finite block dimensions subject to a weighted Frobenius bound on the off-diagonal block columns of $Q/L$.

## Reading the claims

The average is taken after the operator norm. For the optimization lower bound an admissible initial point can depend on the drawn order. The results do not transfer automatically to a fixed starting point.

The finite support and projection results are also accompanied by two partial Lean developments. See VERIFY.md for their exact boundary.

## Reproduction

Use a clean copy. Check the distributed files before rebuilding the PDF. Use Python 3.12 with assertions enabled, with NumPy 2.2.6. A command-line replay is provided.

```sh
python3 -IB -X utf8 verify.py
pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode paper.tex
pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode paper.tex
pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode paper.tex
```

The tests compare the recorded output with a fresh run, allowing differences in line endings. Numerical library and platform differences can affect rounded values. The PDF was built with pdfTeX and TeX Live 2023. Fonts and timestamps can change PDF hashes. The checksums identify the supplied version.

The supplement includes [Support.lean](Support.lean) and [Degree.lean](Degree.lean). The Lean checks are separate from the Python run. See [how to replay them](VERIFY.md#lean-boundary).

## Citation and reuse

Please use [CITATION.cff](CITATION.cff) or [BibTeX](CITATION.bib). Cite the commit for a specific snapshot. [SHA-256 manifest](SHA256SUMS) · [MIT for code](LICENSE) · [CC BY 4.0 for the manuscript and documentation](LICENSE-docs) · [Scope](LICENSING.md).
