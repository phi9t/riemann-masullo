# Formalization map: dual-row frequency transition

## Status

`ClippedFourierRow.lean` is an uncompiled research candidate. It contains proof terms, not admitted proofs. No compiler or axiom-audit success is claimed. It remains outside `RiemannMasullo/`, whose modules build automatically.

Source and API review used upstream `258ef88c1fa79f57cefc256f34dd3525d33bb094`. The delivery branch is based on fork main `9c791d74a81f1191d900e6d96f1270acee9b033e` so it carries only the research files, without unrelated upstream workflow changes. Its unchanged pins are Lean `v4.36.0` and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.

## First implemented support statements

The candidate uses Mathlib's existing inverse Fourier transform and proves:

1. An integrable profile remains integrable after an almost everywhere measurable unit-bounded multiplier.
2. The inverse Fourier transform of every such clipped profile has pointwise norm at most the original profile's L1 mass.
3. A measurable real cutoff valued in [0,1] is a direct specialization.

These statements address an actual moving-row estimate: the profile is fixed while the survival mask becomes steep. There is no assumption of a uniform derivative bound, fixed transition width, theta-dual norm bound, or final trace estimate.

The first integrability statement is a named specialization of Mathlib's `Integrable.bdd_mul`; the substantive uniform row statement combines it with `Real.norm_fourier_le_integral_norm` and `Real.fourierInv_eq_fourier_neg`. These are applications of existing Mathlib results, not claims of a new general Fourier theorem.

## A simpler route to the absolute scalar rate

The O(B^-1) scalar bound does not require the stronger bounded-variation Fourier-tail theorem. Uniform L1 control of the clipped Fourier profiles already gives a uniform L-infinity bound on their inverse transforms. In the recentered source coordinate, the missing lower interval has length O(B^-1), and the upper interval begins at scale B^3.

For the source estimate f(x)=O(x^-3/2 (1+log x)^3), the upper L1 tail is O(B^-3/2 (1+log B)^3)=o(B^-1). Thus the first scalar proof can use only the uniform Fourier row bound and a source-tail estimate.

Bounded variation is still useful for the sharper separate upper-tail estimate O(B^-9/2 (1+log B)^3), the limiting absolute coefficient, and the conditional Mellin argument. It should not be made a needless prerequisite of the initial absolute O(B^-1) result.

## Existing project interfaces

The following source pins were read independently.

| Source | Reusable declarations | Scope |
| --- | --- | --- |
| mrshu/riemann-masullo at f3299294b8ec02a06361b21b0ec29bc9935059ec, `RiemannMasullo/Ch12_TraceGeometric/Sec4_SmoothMass.lean` | `RiemannMasullo.Isolated.avgCutoff`, `avgCutoff_antitone`, `measurable_avgCutoff`, `avgCutoff_nonneg`, `avgCutoff_le_one`, `avgCutoff_eq_integral`, `avgCutoff_eq_one`, `avgCutoff_eq_zero` | Actual survival-function interface. |
| Same pin, `Sec4_SmoothRadiusLawCofinal.lean` | `exists_smoothRadiusLaw`, `symmetricRadiusPath_cofinal`, `tendsto_sqrt_mul_inverseRadius` | Smooth atomless radius laws and square-root path. |
| Same pin, `Sec4_InverseRadiusModulatedCutoff.lean` | `isModulatedCutoff_avgCutoff_sub_inverseRadiusLaw` | Actual inversion-symmetric spatial cutoff. Its proof contains the stronger exact plateau [(L-epsilon)^-1,L-epsilon]; the exported modulated-cutoff structure gives a weaker margin. |
| Same pin, `Sec4_ConcreteCofinalAnnularFamily.lean` | `exists_sLocalTrace_sqrtPath_annularOrbitKernelFamily` | epsilon=(1+abs L)^-1, radius support [L-epsilon,L], frequency support [sqrt L-epsilon,sqrt L]. |
| amilcodes/riemann-masullo at 336ae66fbce3752dc6cb1cc6ed811cc802c931c7, `Sec3_CriticalWindowTrace.lean` | `exists_traceNorm_legs`, `integrable_critical_masked_trace` | Already contains the fixed-input trace-class lift. |
| Same pin, `Sec3_ExteriorJetExhaustion.lean` | `tendsto_traceNorm_right_starProjection`, `integral_masked_trace_sub_le`, `eventually_masked_jet_trace_sub_lt` | Fixed-input exhaustion uniform over admissible lower masks. It does not supply the moving dual-row comparison. |

Read sources:
- https://github.com/mrshu/riemann-masullo/blob/f3299294b8ec02a06361b21b0ec29bc9935059ec/RiemannMasullo/Ch12_TraceGeometric/Sec4_SmoothMass.lean
- https://github.com/mrshu/riemann-masullo/blob/f3299294b8ec02a06361b21b0ec29bc9935059ec/RiemannMasullo/Ch12_TraceGeometric/Sec4_ConcreteCofinalAnnularFamily.lean
- https://github.com/amilcodes/riemann-masullo/blob/336ae66fbce3752dc6cb1cc6ed811cc802c931c7/RiemannMasullo/Ch12_TraceGeometric/Sec3_ExteriorJetExhaustion.lean
- https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Fourier/FourierTransform.lean

## Genuine missing formal interfaces

The exact theta dual, canonical centered-column pairing, explicit rational row/column factorization, and the signed finite-operator discrepancy are mathematical arguments in [issue #7353 comment 7240174535](https://github.com/mccorvie/riemann-masullo/issues/7353#issuecomment-7240174535). The generic helper here does not formalize those constructions.

A useful next pure support lemma is a spatial-defect estimate for a cutoff equal to one on [delta,R]:

    integral over x>0 of |g(x) f(x) (rho(x)-1)|
      <= ||c||_1 * (integral over 0<x<delta of |f(x)|
                    + integral over x>R of |f(x)|),

where g is the actual inverse Fourier transform of a bounded clipping of c. This should prove integrability before splitting the integral. The exact reciprocal plateau can be exposed from the existing survival-function lemmas without changing any current theorem statement.

The stronger signed transition rate requires the weighted moment cancellation from the mathematical proof. It must not be inferred from the absolute bound or inserted as an unexplained hypothesis.

## Validation and integration sequence

1. Source review the candidate and its exact imports against the pinned Mathlib.
2. Compile through the authorized, supervised Argonaut Lean route. Do not invoke a host Lean binary or a detached replacement when manager access is blocked.
3. Record the compiler result and a separate standard-axiom audit for each exported declaration.
4. Only after that evidence, move suitable general lemmas to a focused `ForMathlib/Analysis/Fourier/` module and run the repository's required checks.
5. Keep classical results, conditional nuclear estimates, and verified Lean results explicitly distinguished.

No target theorem, dependency pin, existing declaration, build configuration, or execution owner is changed by this research candidate.
