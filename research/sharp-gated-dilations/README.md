# Sharp coprime dilation sums with spatial and reflected frequency cutoffs

An analytic research note for the rational principal radial component of Masullo §12.3 and Theorem 12.5.1.1. [Manuscript and proofs](SharpSpatialCompletion.tex) · [Upstream exterior-zero comparison](https://github.com/mccorvie/riemann-masullo/issues/5571) · [Square-root radius laws](https://github.com/mccorvie/riemann-masullo/pull/7884)

Let `Y` bound the primes removed, `M` be the inclusive arithmetic cutoff and `T = log Λ` be the spatial aperture. The results use the reviewed radial factor order, with the reflected multiplier on the input side. The probe is fixed and compact smooth. The two-mask estimates in Theorem 5 act on the whole wide input space.

| Result in the manuscript | Scope |
| --- | --- |
| Theorem 2 | In the native flat or polynomial metric, replaces the finite arithmetic sum between the two masks by its Euler multiplier with exponentially small trace-norm error for polynomially growing aperture and sufficiently large `log M / √Y`. The signed local trace identity specifies the translated terms and the continuum return. |
| Lemma 3 | Identifies the limiting kernel with a polar-free rational theta column. The finite-place test at each removed prime is the indicator of the local units. |
| Theorem 4 | With one spatial mask and `T ≥ D√Y`, controls every right-hand zero moment with its multiplicity in a fixed asymmetric output metric. |
| Theorem 5 | With both square-root-path masks and `log M ≥ D√Y`, gives trace norm at most `C exp(−c√Y/log Y)` for the whole critical-line moment space at `T ≥ D√Y` and the whole right-hand moment space at `T ≥ D Y^(3/4)`. The two output metrics are defined in the theorem. Each fixed finite set also admits a return to the original wide metric. |
| Theorem 6 | For a primorial and a single critical-line row, computes a nonzero oscillating term at `T = (log Y)/2 + (s+1)log log Y + u` for suitable tests. No optimal transition scale for the full trace is inferred. |

The signed trace identity keeps both masks, the radius law and the local projection fixed across every translated test at a given finite stage. The signed cancellation of the translated traces, the continuum term and the global polar contribution on one cofinal path remains open. The manuscript proves estimates for the auxiliary arithmetic completion inside the stated local trace identity. The identification of the full intrinsic local trace with the global wide spectral trace remains the mathematical requirement in #5571.

## Lean components

[SharpCoprimeIdentity.lean](SharpCoprimeIdentity.lean) proves the common-divisor indicator and the exact expansion of a coprime sum over the inclusive interval `1 ≤ n ≤ N`. The statements allow arbitrary ring-valued weights and every nonzero modulus. This is the finite filter used before estimating the scalar remainder in Lemma 1.

[SharpDivisorBound.lean](SharpDivisorBound.lean) proves the exponential interpolation inequality and its finite complex-sum version. These capture the elementary bound away from the pole. The logarithmic estimate for small `M/d` at the removable pole is proved separately in the manuscript.

The four declarations were kernel-checked with the pinned Lean 4.36.0 and Mathlib. The combined isolated replay was `1bbb691f7f8d44ecadf59af778b8813b` (exit 0). Each axiom audit reports `propext`, `Classical.choice` and `Quot.sound`. From the repository root with the pinned dependencies installed:

```sh
lake lean research/sharp-gated-dilations/SharpCoprimeIdentity.lean
lake lean research/sharp-gated-dilations/SharpDivisorBound.lean
```

## Reproduction

From this directory with a standard TeX Live installation, run the following command twice.

```sh
pdflatex -interaction=nonstopmode -halt-on-error SharpSpatialCompletion.tex
```

The default scalar and cutoff checks need only Python's standard library. The optional finite-grid check also uses NumPy and mpmath.

```sh
python3 model/sharp_endpoint_check.py --grid
python3 model/gate_crossover_calibration.py
```

On Argonaut Insula, the 72 sharp divisor comparisons had maximum discrepancy `1.626e-14`, including 18 removable-pole cases. In three finite periodic grids the maximum trace-norm discrepancy was `2.400e-14` and the maximum Tate reflection discrepancy was `2.598e-14`. Direct and recentered spatial integrals agreed within relative error `4.72e-10` at the two tested ceilings, one equal to a surviving composite and one nonintegral. The finite cases test signs, endpoints and factors. The density calibration in the second script compares a continuous prime-density integral to its expansion. The continuum estimates and asymptotic over the actual primes are proved in the manuscript. Numerical replay ID `c77ed17788e34d83b9cc6aa3bf1b19d5`.

Upstream main was checked at `ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594` and the physical factorization at PR #7884 head `64d9855b821c6fe12ee1f357aeaca040637effbd`. The analytic theorems are written proofs. The branch contains stand-alone research material and leaves the upstream main proof graph untouched.
