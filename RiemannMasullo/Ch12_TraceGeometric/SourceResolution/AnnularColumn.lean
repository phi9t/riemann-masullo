module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.CriticalLineRow
public import Mathlib.Analysis.Calculus.Deriv.Abs
public import Mathlib.MeasureTheory.Measure.Lebesgue.Integral

/-! Exact realization of a smooth polar-free log probe on the rational unit shell. -/
@[expose] public noncomputable section
open Real MeasureTheory Filter Set
open scoped Topology ContDiff

namespace MasulloSourceResolution

/-- Unit-shell periodization in the rational principal radial chart. -/
def unitShellColumn (a : ℝ → ℂ) (t : ℝ) : ℂ :=
  (2 * exp (t/2) : ℝ) • a (exp t)

private def inverseShell (u : ℝ → ℂ) (y : ℝ) : ℂ :=
  if y = 0 then 0 else (exp (-(log |y|/2))/2) • u (log |y|)

private theorem inverseShell_even (u : ℝ → ℂ) : Function.Even (inverseShell u) := by
  intro y
  simp [inverseShell]

private theorem inverseShell_off (u : ℝ → ℂ) {R : ℝ}
    (hu : ∀ t ∉ Icc (-R) R, u t = 0) (y : ℝ)
    (hy : |y| ∉ Icc (exp (-R)) (exp R)) : inverseShell u y = 0 := by
  by_cases h : y = 0
  · simp [inverseShell,h]
  have hp := abs_pos.mpr h
  have ho : log |y| ∉ Icc (-R) R := by
    intro hi
    exact hy ⟨(Real.le_log_iff_exp_le hp).mp hi.1, (Real.log_le_iff_le_exp hp).mp hi.2⟩
  simp only [inverseShell, h, ↓reduceIte, hu _ ho, smul_zero]

private theorem inverseShell_smooth (u : ℝ → ℂ) {R : ℝ} (hc : ContDiff ℝ ∞ u)
    (hu : ∀ t ∉ Icc (-R) R, u t = 0) : ContDiff ℝ ∞ (inverseShell u) := by
  rw [contDiff_iff_contDiffAt]
  intro y
  by_cases hy : y = 0
  · subst y
    apply (contDiffAt_const (c := (0:ℂ))).congr_of_eventuallyEq
    have hn : ∀ᶠ z : ℝ in 𝓝 0, |z| < exp (-R) :=
      (continuous_abs.continuousAt.eventually_lt continuousAt_const (by simpa only [abs_zero] using exp_pos (-R)))
    filter_upwards [hn] with z hz
    exact inverseShell_off u hu z fun h ↦ (not_lt_of_ge h.1) hz
  · have hg : ContDiffAt ℝ ∞ (fun z : ℝ ↦ log |z|) y :=
      (Real.contDiffAt_log.mpr (abs_pos.mpr hy).ne').comp y (contDiffAt_abs hy)
    have hh : ContDiffAt ℝ ∞ (fun z : ℝ ↦ (exp (-(log |z|/2))/2) • u (log |z|)) y :=
      ((Real.contDiff_exp.contDiffAt.comp y ((hg.div_const 2).neg)).div_const 2).smul
        (hc.contDiffAt.comp y hg)
    apply hh.congr_of_eventuallyEq
    filter_upwards [eventually_ne_nhds hy] with z hz
    simp [inverseShell,hz]

private theorem inverseShell_exp (u : ℝ → ℂ) (t : ℝ) :
    inverseShell u (exp t) = (exp (-(t/2))/2) • u t := by
  simp [inverseShell, (exp_pos _).ne', abs_of_pos (exp_pos _)]

/-- Every smooth log probe supported in the aperture and annihilating the upper pole
is the pointwise column of an even annular smooth additive source of integral zero. -/
theorem exists_unitShell_source (u : ℝ → ℂ) {R : ℝ} (hc : ContDiff ℝ ∞ u)
    (hu : ∀ t ∉ Icc (-R) R, u t = 0)
    (hpolar : (∫ t : ℝ, exp (t/2) • u t) = 0) :
    ∃ a : ℝ → ℂ, ContDiff ℝ ∞ a ∧ Function.Even a ∧
      (∀ y, |y| ∉ Icc (exp (-R)) (exp R) → a y = 0) ∧
      (∫ y : ℝ, a y) = 0 ∧ unitShellColumn a = u := by
  let a := inverseShell u
  have hoff := inverseShell_off u hu
  have hc' := inverseShell_smooth u hc hu
  have hcs : HasCompactSupport a := HasCompactSupport.intro
    (isCompact_Icc (α := ℝ) (a := -exp R) (b := exp R)) fun y hy ↦
      hoff y (fun h ↦ hy (abs_le.mp h.2))
  have heven := inverseShell_even u
  have hi : Integrable a (volume : Measure ℝ) := hc'.continuous.integrable_of_hasCompactSupport hcs
  have hpos : (∫ y in Ioi 0, a y) = 0 := by
    rw [← integral_comp_exp]
    calc
      _ = ∫ t : ℝ, (1/2:ℝ) • (exp (t/2) • u t) := by
        apply integral_congr_ae (ae_of_all _ fun t ↦ ?_)
        rw [show a (exp t) = _ from inverseShell_exp u t, smul_smul, smul_smul]
        congr 1
        rw [mul_div_assoc', ← Real.exp_add, show t + -(t/2) = t/2 by ring]
        ring
      _ = 0 := by rw [integral_smul, hpolar, smul_zero]
  have haeven (y : ℝ) : a (-y) = a y := heven y
  have hneg : (∫ y in Iic 0, a y) = 0 := by
    simpa only [neg_zero, haeven] using ((integral_comp_neg_Ioi 0 a).symm.trans
      (show (∫ x in Ioi 0, a (-x)) = 0 by simpa only [haeven] using hpos))
  refine ⟨a,hc',heven,hoff,?_,?_⟩
  · rw [← integral_add_compl measurableSet_Iic hi, compl_Iic, hneg, hpos, add_zero]
  · funext t
    rw [unitShellColumn, show a (exp t) = _ from inverseShell_exp u t, smul_smul]
    have h : 2 * exp (t/2) * (exp (-(t/2))/2) = 1 := by
      rw [Real.exp_neg]; field_simp
    rw [h, one_smul]

end MasulloSourceResolution
