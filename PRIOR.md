# Prior work and scope of the claims

The closest earlier question concerns where the average is taken when measuring the size of a randomly reordered triangular matrix. The optimization results also depend on when the order is sampled and when the initial point is chosen.

## Random triangular truncation

[Oswald and Zhou (2017)](https://doi.org/10.1007/s00211-016-0829-7), equation (14), ask whether the mean triangular norm of a uniformly reordered Hermitian matrix admits a bound $C_n\|X\|$ with $C_n=o(\log n)$. The least such constant at each dimension is the worst-case mean studied in *The average after the norm*.

Their Theorem 3 and equation (2) of the [2023 correction](https://doi.org/10.1007/s00211-023-01365-9) concern the existence of a favorable order. The correction also gives an identity for the random triangular part $M$, expressed in the original coordinates. Writing $X_0$ for $X$ with its diagonal removed, it gives


$$
\mathbb E(MM^*)=
\tfrac13 X_0^2+\tfrac16\operatorname{diag}(X_0^2).
$$


This controls the expected squared action on each fixed vector. The distinction matters because


$$
\|\mathbb E(MM^*)\|
=\sup_{\|u\|=1}\mathbb E\|M^*u\|^2
\le \mathbb E\|M\|^2.
$$


The maximizing direction on the right can depend on the order. The identity alone therefore leaves the required upper bound unresolved.

The manuscript claims that the worst-case mean is asymptotic to $\pi^{-1}\log\log n$, including for real symmetric contractions. It also gives uniform moment and quantile bounds and claims finite-dimensional minimaxity of the uniform distribution among input-independent order laws. The bounds leave the second term of the mean undetermined.

## Deterministic estimates and related rearrangements

The Fourier calculation, spectral-sign example and constant-vector test in *A common deterministic scale* follow [Zhou (2016)](https://doi.org/10.1002/nla.2045). The deterministic logarithmic growth and its leading coefficient belong to the earlier theory. [Wang (2026)](https://hexagonmath.org/2612.05182) addresses deterministic additive constants for strict and inclusive truncation on complex matrices.

[Zhou (2022)](https://doi.org/10.1186/s13660-022-02863-4), Theorem 1, includes a favorable simultaneous permutation and an estimate taking the permutation average inside the norm. [Kashin (1980)](https://arar.sci.am/publication/122452) studies favorable permutations for $\ell_2$-to-$\ell_q$ norms with $q<2$. The averaging assertion on page 390 of the [original paper](https://homepage.mi-ras.ru/~kashin/download/22_1980_izv_an_assr.pdf) permutes columns alone. The present manuscript applies one permutation to both indices and averages the resulting Euclidean operator norms.

## Block updates with one reused order

[Sun and Hong](https://arxiv.org/abs/1512.04680) obtain cyclic proximal-gradient bounds with a squared logarithmic factor for composite least squares. [Beck, Pauwels and Sabach](https://arxiv.org/abs/1502.03716) analyze block conditional gradients with arbitrary sweep permutations. [Braun and coauthors](https://doi.org/10.1007/s10957-026-03068-1) cover simultaneous componentwise short steps and repeated cyclic activation.

The manuscript studies these established types of updates using one stable sort of independent discrete labels, reused throughout. Under a weighted Frobenius bound on off-diagonal block columns and an initial gap restriction, it claims matching worst-case rates for both methods. With $B$ determined by the block count, label count and column budget, the normalized rates are $\min\{1,B^2/t\}$ for denominator $L$ and $\min\{1,B/t\}$ for optimized sweep multipliers, up to absolute factors.

[Wright and Lee](https://arxiv.org/abs/1706.00908) study fresh permutations on a particular quadratic family. [Li and Sun](https://arxiv.org/abs/2612.09654) assume strong convexity and independent uniform permutations across sweeps, with the initial-condition supremum outside the expectation.

Here the initial point may depend on the observed order. The large-budget lower bound uses that freedom and allows block dimensions to grow factorially. Its dependence on the budget remains unestablished under a fixed dimension limit. The analysis also leaves open comparisons with independent reshuffling and makes no running-time claim.

## Comparisons still open

The statement of [Bourgain and Tzafriri, Theorem 8.4](https://doi.org/10.1007/BF02772174) requires a direct comparison of the norm, dimension and sampling law. The [Cologne thesis listing](https://numana.uni-koeln.de/qualifizierungsarbeiten/bachelorarbeiten) for March 2023 does not provide the proof needed to rule out overlap. Neither full passage was available for this comparison. An additional [Research Square lead](https://doi.org/10.21203/rs.3.rs-11357445/v1) has unverified bibliographic identity and content and is not used as evidence. No priority conclusion follows from these gaps.
