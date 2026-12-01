# Verification of the prime observations and window estimates

The mathematical manuscripts accompanying the three upstream pull requests contain written analytic proofs. Three component lemmas were replayed in Lean, and seven executable checks cover finite examples, signs, edge terms and normalizations. The seven upstream target declarations retain their existing dependence on the admitted exterior-zero trace theorem. [Issue #5571](https://github.com/mccorvie/riemann-masullo/issues/5571) · [Upstream inventory](https://github.com/mccorvie/riemann-masullo/issues/7349)

| Upstream submission | Contents |
|---|---|
| [Rational prime observations, #7931](https://github.com/mccorvie/riemann-masullo/pull/7931) | Prescribed multiplicative windows, positive Gauss sampling, effective prime weights, the rational spline and signed height truncation. The arithmetic single-site filter has the opposite sign from the wide spectral filter. |
| [Physical signed comparison, #7932](https://github.com/mccorvie/riemann-masullo/pull/7932) | Bounded-window recovery, full-window conditioning, and a summable error combining seven distinct sieve completions. |
| [Hecke prime ideals, #7933](https://github.com/mccorvie/riemann-masullo/pull/7933) | One-sided fixed-character abscissa, oriented multiplicities, critical-line square correction, and smooth ideal truncation in exponential weights. |

## Reproduction

Run these commands from the repository root with Python 3, NumPy, SciPy and mpmath.

```sh
python research/prime-moments/check_sparse_observation.py
python research/prime-moments/check_xi_kernel.py
python research/prime-moments/check_prime_estimate.py
python research/prime-moments/check_rational_spline.py
python research/prime-moments/check_character_moments.py
python research/signed-comparison/check_window_recovery.py
python research/character-insertion/check_smooth_ideal_cutoff.py
```

| Check | Observed result |
|---|---|
| Sparse quadrature | Complex mode comparison agreed within $2.2\times10^{-14}$. A conjugate pair with zero integer samples has positive and negative sampled mass about $0.3373$ and $0.3784$. |
| Xi-kernel signs and normalization | Bilateral Mellin transform, two orientations of the division integral at the first critical-line zero, and the divided transform agreed within $10^{-31}$. |
| Effective prime weights | At $X=2{,}000{,}000$, the two sign masses divided by $\sqrt X$ were $0.035979$ and $0.036333$, with common predicted limit $0.036206$. The square-to-first-row identity agreed within $2.8\times10^{-16}$. |
| Rational spline | Sixteen knots through derivative order eight and five exact Mellin identities passed. The first-zero transform and real-place sign were checked independently at high precision. |
| Dirichlet orientation | The compact quartic-character prime sum modulo five agreed with the Euler calculation within $1.3\times10^{-14}$. Conjugating the character changed the observed real sign. |
| Physical window | Buchstab jumps at integers two through six passed. At $\log Y=2000,4000,8000$ respectively, the calculation reduced the bounded-window $H_g(1/6)$ errors from $0.1470$ to $0.0740$ to $0.0371$ in the continuous approximation. The discrete-prime replacement is justified in the manuscript. |
| Smooth ideal endpoint | At $M=16384$ the Gaussian lattice sum and the zeta–Dirichlet calculation differed by $3.41\times10^{-8}$ or less at $q=1/8$, and by $7.01\times10^{-12}$ or less in the finite part at the pole. |

With the repository’s pinned Lean 4.36.0 and Mathlib, replay the standalone files as follows.

```sh
lake env lean research/prime-moments/SignedMass.lean
lake env lean research/prime-moments/BinomialPhase.lean
```

All three declarations printed exactly the standard axioms `propext`, `Classical.choice` and `Quot.sound`. The first file proves two finite signed-mass inequalities. The second proves convergence of binomial averages for arbitrary block starts and an absolutely summable family of complex modes. The assumption of an independent lower bound for the ordinary-prime observation still has no proof.

## Research and review record

At fork base `5fbc9db7849ae98a8d3f9375857cb226cdfc50ff`, four groups of 16 Canary workers examined the rational prime estimate, the inverse problem, the completed local trace and the general-field extension. The dispatch and terminal records show **64 distinct runs, 64 completed reports and a peak of 64 live runs**. The model and effort were checked against the execution context of each run. All recorded `gpt-6.2-astra` with `max` reasoning. The SHA-256 digest of the sorted group, assignment and report-digest triples in compact JSON is `eb3fee5dc88503d1cd726ccd29f6b881bce87d63dae8ba5cf0d1f703ea231588`. Three additional session agents checked proofs, prepared derivations and evaluated examples.

Independent checks examined the xi-kernel division at multiple zeros, integer rounding, signed Gauss quadrature, Buchstab jumps at the lower endpoint, the full physical-window upper edge, the Dirichlet versus dual character orientation, and the matched continuum at the principal pole. Review made explicit the exclusion of the Stieltjes atom at zero in the window-inversion matrix, and the opposite signs of the arithmetic and spectral single-zero extraction. The research files sit outside the imports of the seven upstream targets. The project’s dependency and comparator status here were audited from source and the upstream inventory.
