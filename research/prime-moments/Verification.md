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

## Fixed-prime-budget comparison and real-place filter

For the two-stage result, the following additional executables run on the committed research tree using Python, NumPy, SciPy and mpmath.

```sh
python research/signed-comparison/check_two_stage_endpoint.py
python research/signed-comparison/check_sharp_seam.py
python research/signed-comparison/check_common_level_calibration.py
python research/signed-comparison/check_common_modulus.py
python research/signed-comparison/check_finite_mobius_transfer.py
python research/prime-moments/check_compact_prime_intervals.py
python research/prime-moments/check_gaussian_frequency.py
python research/tate-wall/check_archimedean_wall_filter.py
lake env lean research/tate-wall/WallFilter.lean
```

The two-stage endpoint replay compares the first four left derivatives of the Buchstab series with an independent Stieltjes integral, with maximum difference below $6\times10^{-16}$. The sharp-seam check scans actual prime stages in the transition model. Two quadrature orders agree on the stage and on the small correcting translation. At the two test indices the chosen primes are 28,949 and 90,481. These model computations check factors and signs in the proof. The common-band proof uses analytic independence of the calibration rows. Its matrix check includes exact derivative jumps, and the Möbius replay includes 57 exactly vanishing prime-power samples.

On the ordinary-prime side the two orders of integration for the compact interval filters agree within $1.9\times10^{-64}$. For the Gaussian frequency test, independent evaluations of a finite signed prime sum agree to relative error below $6\times10^{-48}$. The real-place check includes 114 rational root substitutions and a physical orbital integral compared with its Mellin evaluation. All six finite-filter declarations in WallFilter.lean passed Lean 4.36.0 with the standard axioms `propext`, `Classical.choice` and `Quot.sound`. The analytic trace comparisons and prime estimates are written proofs. [Window and prime-interval proofs](CompactZeroFilter.md) · [Two-stage trace recovery](../signed-comparison/TwoStagePrimeRecovery.md) · [Real-place proof and scope](../tate-wall/ArchimedeanWallFilter.md)

The follow-up wave used fork base `f5ad6d000f3a917f515fd88e6e7f7abb6961546b`. Five groups of sixteen produced **80 distinct terminal reports, with 80 runs active at peak**. A replay compared the launch and terminal records with each thread's stored execution context. Every thread recorded `gpt-6.2-astra` and `max`. The SHA-256 digest of the sorted group, assignment and report-digest triples is `446b084e9f8e38fd29e5692104dfebb6d65884c9f24fb9b4d251cceebde817eb`. Three additional session agents independently reviewed or extended the proofs. Eight numerical programs were also run from a clean Argonaut checkout of the integrated research tree. The research proofs and the zero-detection criteria leave the main-line exterior-zero theorem open.

The last worker supplied an integer-moment uniqueness proof. The generic affine specialization, the fixed-character Hecke theorem and the fixed-width Chapter 12 trace equivalence were then checked in the repository's own types. The concrete replay used the official build for upstream commit `ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594` (build artifact SHA-256 `be04ffdf2b1834475921705f7f29e1c39ddeb5d0ac758487e31dec41414146ea`). The five public sampling and Hecke declarations printed only `propext`, `Classical.choice` and `Quot.sound`. To replay through Lake, use the following targets.

```sh
lake build RiemannMasullo.ForMathlib.Analysis.Complex.IntegerResolvent
lake build RiemannMasullo.Ch12_TraceGeometric.Sec5_EvenResolvent
python research/resolvent-sampling/check_rational_scalar.py
```

The additional numerical replay evaluates the one-point rational scalar in two ways and pairs conjugate kernels at ten ordinates. The scalar equality with the full critical-line sum remains the missing arithmetic estimate. [Even samples and the rational scalar](../resolvent-sampling/EvenResolventSamples.md)
