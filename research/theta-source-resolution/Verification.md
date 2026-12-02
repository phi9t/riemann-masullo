# Lean verification of the source projection calculation

The principal checked result is `MasulloSourceResolution.zeta_zero_fixed_convolution_half`. Its single-input corollary is `zeta_zero_fixed_probe_half`. Given a real γ with ζ(½ + iγ) = 0 and any D > 0, there exists a single smooth log profile supported inside (0,D). It is the additive convolution of a kernel with itself, and that kernel is supported inside (0,D/2). Its two polar moments vanish and its critical-line Mellin value is one. For every R ≥ D and b ≥ 0 it gives the following inequality in the order-three radial Hilbert space:

$$
\operatorname{Re}\langle x,(P_{\rm shell}-P_{\rm theta})x\rangle\ge \tfrac12.
$$

Here the local generators are even smooth annular real sources of integral zero in the rational unit-shell chart. Every native centered adelic theta lift has a square-integrable half-density representative. Lean identifies the global generator set with the image of any chosen family of rational polar-free adelic sources under this map, at the trivial character and the canonical norm section. The probe is fixed before the aperture, width and family are chosen. The zero hypothesis is on Mathlib's `riemannZeta`. [Theorem and full signature](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/ZetaProbe.lean)

| Claim | What Lean checks |
| --- | --- |
| Probe and local membership | A normalized smooth bump modulated at γ, followed by the differential operator ∂² − ¼, gives both polar cancellations on arbitrarily short support. The inverse shell formula constructs an even smooth source with the required aperture and additive integral. [Probe](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/CompactProbe.lean) · [Convolution and Mellin moments](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/ProbeConvolution.lean) · [Annular source](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/AnnularColumn.lean) |
| Global vanishing | The native Mellin integral of each genuine polar-free theta lift vanishes at positive completed Hecke zero order. The rational continuation comparison carries a zeta zero to that condition. [Source image and square integrability](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/ThetaEnergy.lean) · [Native identity](../../RiemannMasullo/Ch12_TraceGeometric/ThetaLiftCost.lean) · [Rational specialization](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/ZetaProbe.lean) |
| Normalization and sign | The square of the half-density factor is the repository’s symmetric Sobolev density at order three. The full critical-line Mellin row has squared norm two at b = 0 and at most two at b ≥ 0. The real matrix element is the global squared residual minus the local squared residual. [Weight and source spaces](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/NativeThetaProjection.lean) · [Mellin row](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/CriticalLineRow.lean) · [Projection identity](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/ProjectionEstimate.lean) |
| Finite physical masks | A contraction preserving the convolved probe propagates a frequency-tail error through the operators in the written order. An all-orders polynomial tail estimate implies arbitrary inverse powers on T ≥ (1+Y)ᵃ for a > 1. Mixed and quadratic measurements obey explicit perturbation inequalities. The multiplier derivative and bounded-variation Fourier estimates for the actual reflected Tate mask remain to be formalized. [Operator estimates](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/GateTransfer.lean) |
| Multiplicity and finite-source distance | For a tilted source supported below R, the truncated polynomial row vanishes whenever the first k+1 moments vanish. On a fixed upper-supported profile with integrable moments, the row tends to its full zeroth moment. For k = m − 1 the exponential-polynomial integral on the terminal half has matching two-sided bounds with the power (2d)⁻⁽²ᵏ⁺¹⁾. For all s > 1 the integral for the full squared row norm is at most C(1+B), uniformly for R ≥ 1, dR ≥ 2 and negative-wing margin at least c > 0, with B from equation (2) of the divided-source note. The resulting lower distance bound for a normalized tilted target is stated below. [Full integral bound](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/FullWindow.lean) [Truncated moments](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/TruncatedRow.lean) · [Terminal estimates](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/SourceWindow.lean) |
| Remaining identifications and consequences | The explicit coprime-integer periodization in the notes still needs its Lean identification with the adelic generators. The general-order gamma constant for the fixed probe, the matching upper distance estimate using a tapered additive source, the construction of the particular divided target, the regularizer corollary and the full signed orbital trace remain written arguments. [Gated probe](GatedProbe.md) · [Divided-source estimates](SourceResolution.md) |

## Lower bound for finite sources

At a completed zero of order at least m = k+1, Lean proves that the first m tilted Mellin moments of each polar-free native theta source exist and vanish. The polynomial row therefore annihilates every such native profile supported at or below R, and continuity extends annihilation to their closed span. For the trivial rational character, the completed meromorphic order agrees with that of Mathlib's Riemann zeta function throughout the positive half-plane. [Vanishing to the full multiplicity](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/MellinMultiplicity.lean) · [Rational order comparison](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/ZetaProbe.lean)

Let g be a fixed tilted target of upper-bounded support with integral one and absolutely integrable moments through k. For each of its representatives x in the moving Hilbert space and the projection P onto those native trials, Lean proves that there are C > 0 and R₀ ≥ 1 such that

$$
\|x-Px\|^2 \geq \frac{1}{C\left(1+e^{2dR} R^{1-s}/(dR)^{2m-1}\right)} .
$$

This holds for s > 1, R ≥ R₀, d > 0, dR ≥ 2 and lower-wing margin α ≥ c > 0. The constants can be fixed before R, d and α are chosen. Lean also verifies the weight after undoing the Mellin tilt. Applying this result to the specific divided column in the note still requires constructing that target and identifying the explicit coprime periodization in the native chart. The matching upper estimate requires the tapered finite source. [Distance theorem and exact physical weight](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/FiniteSourceLower.lean)

## Replay

Use the repository's pinned Lean and dependency versions. From its root run:

```sh
lake build +RiemannMasullo.Ch12_TraceGeometric.SourceResolution.Verify
lake env lean RiemannMasullo/Ch12_TraceGeometric/SourceResolution/Verify.lean
```

The first command compiles the proofs and their axiom checks as a normal library target. The second replays the transitive axiom reports of the public theorems, including the public zero-moment identity in `ThetaLiftCost`. The expected axioms are `propext`, `Classical.choice`, and `Quot.sound`. This check also follows dependencies in modules which contain other unfinished results. [Axiom checks](../../RiemannMasullo/Ch12_TraceGeometric/SourceResolution/Verify.lean)
