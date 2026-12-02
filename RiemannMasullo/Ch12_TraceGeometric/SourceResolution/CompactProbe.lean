module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.CriticalLineRow
public import Mathlib.Analysis.Calculus.BumpFunction.Normed
public import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
public import Mathlib.Analysis.Calculus.ContDiff.Deriv
public import Mathlib.Analysis.Calculus.Deriv.Support
public import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-! Compact normalized probes with both polar moments removed. -/
@[expose] public noncomputable section
open Function MeasureTheory Set Filter
open scoped Topology ContDiff

namespace MasulloSourceResolution

private def moment (z : ℂ) (v : ℝ → ℂ) := ∫ t : ℝ, v t * Complex.exp (z * t)

private theorem moment_deriv (z : ℂ) {v : ℝ → ℂ}
    (hv : ContDiff ℝ ∞ v) (hs : HasCompactSupport v) :
    moment z (deriv v) = -z * moment z v := by
  let e (t : ℝ) := Complex.exp (z*t)
  have he (t : ℝ) : HasDerivAt e (z * e t) t := by
    simpa [e, mul_comm] using ((Complex.ofRealCLM.hasDerivAt (x := t)).const_mul z).cexp
  have hec : Continuous e := by unfold e; fun_prop
  have hd : ContDiff ℝ ∞ (deriv v) := (contDiff_infty_iff_deriv.mp hv).2
  have hv' (t : ℝ) := (hv.differentiable (by simp)).differentiableAt (x := t) |>.hasDerivAt
  have h1 : Integrable (v * (fun t ↦ z * e t)) := (hv.continuous.mul (continuous_const.mul hec)).integrable_of_hasCompactSupport hs.mul_right
  have h2 : Integrable (deriv v * e) := (hd.continuous.mul hec).integrable_of_hasCompactSupport hs.deriv.mul_right
  have h3 : Integrable (v * e) := (hv.continuous.mul hec).integrable_of_hasCompactSupport hs.mul_right
  have h := integral_mul_deriv_eq_deriv_mul_of_integrable
    (fun t _ ↦ hv' t) (fun t _ ↦ he t) h1 h2 h3
  have h' : (∫ t, v t * (z * e t)) = z * moment z v := by
    simp only [moment, ← integral_const_mul, e]; congr 1; funext t; ring
  rw [h'] at h
  change (∫ t, deriv v t * e t) = _
  linear_combination h

private def stripPoles (v : ℝ → ℂ) (t : ℝ) := deriv (deriv v) t - (1/4 : ℂ) * v t

private theorem moment_stripPoles (z : ℂ) {v : ℝ → ℂ}
    (hv : ContDiff ℝ ∞ v) (hs : HasCompactSupport v) :
    moment z (stripPoles v) = (z^2-1/4) * moment z v := by
  have hd : ContDiff ℝ ∞ (deriv v) := (contDiff_infty_iff_deriv.mp hv).2
  have hd2 : ContDiff ℝ ∞ (deriv (deriv v)) := (contDiff_infty_iff_deriv.mp hd).2
  let e (t : ℝ) := Complex.exp (z*t)
  have he : Continuous e := by unfold e; fun_prop
  have h2 : Integrable (deriv (deriv v) * e) := (hd2.continuous.mul he).integrable_of_hasCompactSupport hs.deriv.deriv.mul_right
  have h0 : Integrable (v * e) := (hv.continuous.mul he).integrable_of_hasCompactSupport hs.mul_right
  have hh : moment z (stripPoles v) = moment z (deriv (deriv v)) - (1/4:ℂ)*moment z v := by
    unfold moment stripPoles
    simp_rw [sub_mul, mul_assoc]
    exact (integral_sub h2 (h0.const_mul _)).trans (by rw [integral_const_mul]; rfl)
  rw [hh,moment_deriv z hd hs.deriv,moment_deriv z hv hs]
  ring

/-- For every frequency and every positive A, a smooth compact probe can be
supported inside (0,A), kill both polar moments, and have Mellin value exactly one. -/
theorem exists_compact_polar_probe (γ : ℝ) {A : ℝ} (hA : 0 < A) :
    ∃ u : ℝ → ℂ, ContDiff ℝ ∞ u ∧ tsupport u ⊆ Ioo 0 A ∧
      (∫ t : ℝ, u t * Complex.exp ((1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, u t * Complex.exp ((-1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, u t * Complex.exp ((γ:ℂ)*Complex.I*t)) = 1 := by
  let φ : ContDiffBump (A/2) := ⟨A/8,A/4,by linarith,by linarith⟩
  let z := (γ:ℂ)*Complex.I
  let v (t : ℝ) := ((φ.normed volume t : ℝ) : ℂ) * Complex.exp (-(z*t))
  have hcφ := φ.contDiff_normed (μ := (volume : Measure ℝ)) (n := ⊤)
  have hcast : ContDiff ℝ ∞ ((↑) : ℝ → ℂ) := Complex.ofRealCLM.contDiff
  have hvc : ContDiff ℝ ∞ v := by unfold v; exact (hcast.comp hcφ).mul ((contDiff_const.mul hcast).neg.cexp)
  have hvs : tsupport v ⊆ Metric.closedBall (A/2) (A/4) := by
    change tsupport v ⊆ Metric.closedBall (A/2) φ.rOut
    rw [← φ.tsupport_normed_eq (μ := volume)]
    apply closure_mono
    intro t ht
    contrapose ht
    simp [v, notMem_support.mp ht]
  have hcomp : HasCompactSupport v := (isCompact_closedBall _ _).of_isClosed_subset isClosed_closure hvs
  have hzv : moment z v = 1 := by
    simp only [moment, v, mul_assoc, ← Complex.exp_add, neg_add_cancel, Complex.exp_zero, mul_one,
      integral_complex_ofReal, φ.integral_normed, Complex.ofReal_one]
  let c := z^2-1/4
  have hne : c ≠ 0 := by
    have hreal : c.re = -(γ^2)-1/4 := by simp [c,z,pow_two,Complex.mul_re,Complex.mul_im]
    intro hh
    rw [hh,Complex.zero_re] at hreal
    nlinarith [sq_nonneg γ]
  let u (t : ℝ) := c⁻¹ * stripPoles v t
  have hd := (contDiff_infty_iff_deriv.mp hvc).2
  have hd2 := (contDiff_infty_iff_deriv.mp hd).2
  refine ⟨u, by unfold u stripPoles; fun_prop, ?_, ?_, ?_, ?_⟩
  · have hsu : tsupport u ⊆ tsupport v := by
      apply closure_minimal _ isClosed_closure
      intro t ht
      by_contra hout
      have h0 : v t = 0 := notMem_support.mp (fun h ↦ hout (subset_closure h))
      have h2 : deriv (deriv v) t = 0 := notMem_support.mp (fun h ↦ hout (tsupport_deriv_subset (support_deriv_subset h)))
      exact ht (by simp [u,stripPoles,h0,h2])
    intro t ht
    have hb := hvs (hsu ht)
    rw [Metric.mem_closedBall,Real.dist_eq,abs_le] at hb
    constructor <;> linarith [hb.1,hb.2]
  all_goals
    have hm (w : ℂ) : moment w u = c⁻¹ * ((w^2-1/4) * moment w v) := by
      rw [← moment_stripPoles w hvc hcomp]
      simp only [moment,u,mul_assoc,integral_const_mul]
  · change moment _ u = 0
    rw [hm]; norm_num
  · change moment _ u = 0
    rw [hm]; norm_num
  · change moment z u = 1
    rw [hm,hzv,mul_one]
    exact inv_mul_cancel₀ hne

end MasulloSourceResolution
