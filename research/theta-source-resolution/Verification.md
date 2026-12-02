# Lean verification of the source projection calculation

The principal checked result is `MasulloSourceResolution.zeta_zero_fixed_probe_half`. Given a real γ with ζ(½ + iγ) = 0 and any D > 0, there exists a single smooth log profile supported inside (0,D). Its two polar moments vanish and its critical-line Mellin value is one. For every R ≥ D and b ≥ 0 it gives the following inequality in the order-three radial Hilbert space:

$$
\operatorname{Re}\langle x,(P_{\rm shell}-P_{\rm theta})x\rangle\ge \tfrac12.
$$

Here the local generators are even smooth annular real sources of integral zero in the rational unit-shell chart. The global generators are the square-integrable half-density representatives of the native centered adelic theta lifts of any chosen family of rational polar-free adelic sources, at the trivial character and the canonical norm section. The probe is fixed before the aperture, width and family are chosen. The zero hypothesis is on Mathlib's `riemannZeta`. [Theorem and full signature](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/ZetaProbe.lean)

| Claim | What Lean checks |
| --- | --- |
| Probe and local membership | A normalized smooth bump modulated at γ, followed by the differential operator ∂² − ¼, gives both polar cancellations on arbitrarily short support. The inverse shell formula constructs an even smooth source with the required aperture and additive integral. [Probe](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/CompactProbe.lean) · [Annular source](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/AnnularColumn.lean) |
| Global vanishing | The native Mellin integral of each genuine polar-free theta lift vanishes at positive completed Hecke zero order. The rational continuation comparison carries a zeta zero to that condition. [Native identity](../../RiemannMasullo/Ch12_TraceGeometric/ThetaLiftCost.lean) · [Rational specialization](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/ZetaProbe.lean) |
| Normalization and sign | The square of the half-density factor is the repository’s symmetric Sobolev density at order three. The full critical-line Mellin row has squared norm two at b = 0 and at most two at b ≥ 0. The real matrix element is the global squared residual minus the local squared residual. [Weight and source spaces](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/NativeThetaProjection.lean) · [Mellin row](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/CriticalLineRow.lean) · [Projection identity](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/ProjectionEstimate.lean) |
| Finite physical masks | A contraction preserving the convolved probe propagates a frequency-tail error through the operators in the written order. An all-orders polynomial tail estimate implies arbitrary inverse powers on T ≥ (1+Y)ᵃ for a > 1. Mixed and quadratic measurements obey explicit perturbation inequalities. The multiplier derivative and bounded-variation Fourier estimates for the actual reflected Tate mask remain to be formalized. [Operator estimates](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/GateTransfer.lean) |
| Multiplicity and finite-source distance | For k = m − 1 the exponential-polynomial integral on the terminal half has matching two-sided bounds with the power (2d)⁻⁽²ᵏ⁺¹⁾. The full two-sided distance estimate also requires control away from this interval and a matching approximant from a genuine tapered source. [Terminal estimates](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/SourceWindow.lean) |
| Remaining identifications and consequences | The explicit coprime-integer periodization in the notes still needs its Lean identification with the adelic generators. The general-order gamma constant, the divided-source distance and regularizer corollaries, and the entire signed orbital trace are outside the checked theorem. [Gated probe](GatedProbe.md) · [Divided-source estimates](SourceResolution.md) |

## Replay

Use the repository's pinned Lean and dependency versions. From its root run:

```sh
lake build +RiemannMasullo.Ch12_TraceGeometric.SourceResolution.ZetaProbe +RiemannMasullo.Ch12_TraceGeometric.SourceResolution.GateTransfer
lake env lean research/theta-source-resolution/Verify.lean
```

The first command compiles the proofs. The second checks the transitive axiom reports of the public theorems, including the public zero-moment identity in `ThetaLiftCost`. The expected axioms are `propext`, `Classical.choice`, and `Quot.sound`. This check also follows dependencies in modules which contain other unfinished results. [Axiom checks](Verify.lean)
