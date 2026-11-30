module

public import Mathlib.Analysis.Fourier.FourierTransform

/-! # A uniform bound for clipped Fourier rows

Research candidate for the dual-row frequency-transition estimate in issue #7353.
This file uses Mathlib's inverse Fourier transform directly. It does not define
a theta dual, assert the global trace comparison, or assume a reciprocal-zeta
estimate.

The source has been reviewed against the pinned Mathlib API but has not yet
been checked by Lean. Keep it outside the automatically built library until
the supported Argonaut execution route has produced a compiler receipt.
-/

@[expose] public noncomputable section

set_option autoImplicit false

open MeasureTheory
open scoped FourierTransform

namespace RiemannMasullo

/-- An integrable Fourier profile remains integrable after multiplication by
an almost everywhere unit-bounded measurable clipping mask. -/
theorem integrable_mul_fourierClip
    (c m : ℝ → ℂ) (hc : Integrable c)
    (hm : AEStronglyMeasurable m volume)
    (hbound : ∀ᵐ x ∂volume, ‖m x‖ ≤ 1) :
    Integrable (fun x ↦ m x * c x) :=
  hc.bdd_mul hm hbound

/-- Every clipped inverse Fourier row is bounded by the same profile L¹ mass.
No derivative bound on the mask, or lower bound on its transition width,
is required. -/
theorem norm_fourierInv_mul_clip_le
    (c m : ℝ → ℂ) (hc : Integrable c)
    (hm : AEStronglyMeasurable m volume)
    (hbound : ∀ᵐ x ∂volume, ‖m x‖ ≤ 1) (x : ℝ) :
    ‖𝓕⁻ (fun z ↦ m z * c z) x‖ ≤ ∫ z : ℝ, ‖c z‖ := by
  have hmc : Integrable (fun z ↦ m z * c z) :=
    integrable_mul_fourierClip c m hc hm hbound
  rw [Real.fourierInv_eq_fourier_neg]
  apply (Real.norm_fourier_le_integral_norm _ _).trans
  apply integral_mono_ae hmc.norm hc.norm
  filter_upwards [hbound] with z hz
  rw [norm_mul]
  exact mul_le_of_le_one_left (norm_nonneg (c z)) hz

/-- In particular, all measurable real cutoffs with values in [0,1] give the
same uniform inverse-Fourier bound. Survival cutoffs in the actual transition
model have these hypotheses even when their transition widths tend to zero. -/
theorem norm_fourierInv_real_clip_le
    (c : ℝ → ℂ) (m : ℝ → ℝ) (hc : Integrable c)
    (hm : Measurable m) (hzero : ∀ z, 0 ≤ m z) (hone : ∀ z, m z ≤ 1)
    (x : ℝ) :
    ‖𝓕⁻ (fun z ↦ (m z : ℂ) * c z) x‖ ≤ ∫ z : ℝ, ‖c z‖ := by
  apply norm_fourierInv_mul_clip_le c (fun z ↦ (m z : ℂ)) hc
    (Complex.measurable_ofReal.comp hm).aestronglyMeasurable
  exact ae_of_all _ fun z ↦ by
    simpa only [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hzero z)]
      using hone z

end RiemannMasullo
