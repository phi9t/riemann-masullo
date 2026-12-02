module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.CompactProbe
public import Mathlib.Analysis.Calculus.ContDiff.Convolution

/-! Convolving the two fixed smooth kernels used by the gated probe. -/
@[expose] public noncomputable section
open MeasureTheory Set Function
open scoped Topology Pointwise ContDiff Convolution
namespace MasulloSourceResolution

/-- Ordinary additive convolution in the rational radial log coordinate. -/
def logConvolution (h k : ℝ → ℂ) : ℝ → ℂ :=
  convolution h k (ContinuousLinearMap.mul ℝ ℂ) volume

/-- Multiplying the compact kernels' two Mellin values gives the Mellin value
of their convolution for any complex frequency, including the two real poles. -/
theorem logConvolution_moment (h k : ℝ → ℂ) (hh : Continuous h) (hk : Continuous k)
    (hhs : HasCompactSupport h) (hks : HasCompactSupport k) (z : ℂ) :
    (∫ t : ℝ, logConvolution h k t * Complex.exp (z*t)) =
    (∫ t : ℝ, h t * Complex.exp (z*t)) * (∫ t : ℝ, k t * Complex.exp (z*t)) := by
  let e (t : ℝ) := Complex.exp (z*t)
  have he : Continuous e := by unfold e; fun_prop
  have hhi : Integrable (h*e) := (hh.mul he).integrable_of_hasCompactSupport hhs.mul_right
  have hki : Integrable (k*e) := (hk.mul he).integrable_of_hasCompactSupport hks.mul_right
  have point (t : ℝ) : logConvolution h k t * e t = logConvolution (h*e) (k*e) t := by
    change (∫ x : ℝ, h x * k (t-x)) * e t = ∫ x : ℝ, ((h x * e x)*(k (t-x)*e (t-x)))
    rw [← integral_mul_const]
    apply integral_congr_ae (Filter.Eventually.of_forall fun x ↦ ?_)
    have hex : e x * e (t-x) = e t := by
      unfold e; rw [← Complex.exp_add]; congr 1; push_cast; ring
    rw [← hex]
    ring
  change (∫ t, logConvolution h k t * e t) = _
  simp_rw [point]
  exact integral_convolution (ContinuousLinearMap.mul ℝ ℂ) hhi hki

/-- The fixed physical input may be the convolution of two normalized kernels
of arbitrarily short support. Both poles still have value zero and the selected
critical-line frequency still has value one. Here the same kernel serves twice. -/
theorem exists_convolved_polar_probe (γ : ℝ) {D : ℝ} (hD : 0 < D) :
    ∃ h : ℝ → ℂ, ContDiff ℝ ∞ h ∧ tsupport h ⊆ Ioo 0 (D/2) ∧
      (∫ t : ℝ, h t * Complex.exp ((1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, h t * Complex.exp ((-1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, h t * Complex.exp ((γ:ℂ)*Complex.I*t)) = 1 ∧
      let u := logConvolution h h
      ContDiff ℝ ∞ u ∧ tsupport u ⊆ Ioo 0 D ∧
      (∫ t : ℝ, u t * Complex.exp ((1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, u t * Complex.exp ((-1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, u t * Complex.exp ((γ:ℂ)*Complex.I*t)) = 1 := by
  obtain ⟨h,hc,hs,hp,hm,hn⟩ := exists_compact_polar_probe γ (show 0 < D/2 by linarith)
  have hh : HasCompactSupport h := isCompact_Icc.of_isClosed_subset isClosed_closure
    (hs.trans (Ioo_subset_Icc_self (a := 0) (b := D/2)))
  refine ⟨h,hc,hs,hp,hm,hn,hh.contDiff_convolution_right _ hc.continuous.locallyIntegrable hc,?_,?_,?_,?_⟩
  · have hsub : tsupport (logConvolution h h) ⊆ tsupport h + tsupport h :=
      closure_minimal ((support_convolution_subset (ContinuousLinearMap.mul ℝ ℂ)).trans
        (add_subset_add subset_closure subset_closure)) (IsCompact.add hh hh).isClosed
    intro t ht
    obtain ⟨a,ha,b,hb,rfl⟩ := hsub ht
    obtain ⟨ha₁,ha₂⟩ := hs ha
    obtain ⟨hb₁,hb₂⟩ := hs hb
    exact ⟨by linarith,by linarith⟩
  all_goals rw [logConvolution_moment h h hc.continuous hc.continuous hh hh]
  · rw [hp,zero_mul]
  · rw [hm,zero_mul]
  · rw [hn,one_mul]

end MasulloSourceResolution
