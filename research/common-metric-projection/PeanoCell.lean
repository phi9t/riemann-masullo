module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FunProp

/-! # The signed Peano kernel on one trapezoid cell -/

public section

namespace Masullo.PeanoCell

open MeasureTheory
open scoped Interval

/-- The signed trapezoid error on a single interval. This version also applies
to complex-valued integrands and to functions with merely integrable second
derivative whenever the stated pointwise derivative hypotheses hold. -/
theorem trapezoid_error_eq_kernel {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] {a b : ℝ} {f f₁ f₂ : ℝ → E}
    (h₁ : ∀ x ∈ Set.uIcc a b, HasDerivWithinAt f (f₁ x) (Set.uIcc a b) x)
    (h₂ : ∀ x ∈ Set.uIcc a b, HasDerivWithinAt f₁ (f₂ x) (Set.uIcc a b) x)
    (hi₁ : IntervalIntegrable f₁ volume a b)
    (hi₂ : IntervalIntegrable f₂ volume a b) :
    (∫ u in a..b, ((u - a) * (b - u) / 2) • f₂ u) =
      ((b - a) / 2) • (f a + f b) - ∫ u in a..b, f u := by
  let p : ℝ → ℝ := fun u => (u - a) * (b - u) / 2
  let q : ℝ → ℝ := fun u => (a + b) / 2 - u
  have hp (x : ℝ) : HasDerivAt p (q x) x := by
    convert (((hasDerivAt_id x).sub_const a).mul
      ((hasDerivAt_const x b).sub (hasDerivAt_id x))).div_const 2 using 1 <;>
        dsimp [p, q]; ring
  have hq (x : ℝ) : HasDerivAt q (-1) x := by
    convert ((hasDerivAt_const x ((a + b) / 2)).sub (hasDerivAt_id x)) using 1 <;>
      simp [q, Pi.sub_def]
  have iq : IntervalIntegrable q volume a b :=
    (show Continuous q by dsimp [q]; fun_prop).intervalIntegrable _ _
  have hb₁ := intervalIntegral.integral_smul_deriv_eq_deriv_smul_of_hasDerivWithinAt
    (u := p) (u' := q) (fun x _ => (hp x).hasDerivWithinAt) h₂ iq hi₂
  have hb₂ := intervalIntegral.integral_smul_deriv_eq_deriv_smul_of_hasDerivWithinAt
    (u := q) (u' := fun _ => (-1 : ℝ)) (fun x _ => (hq x).hasDerivWithinAt) h₁
    intervalIntegrable_const hi₁
  have pa : p a = 0 := by simp [p]
  have pb : p b = 0 := by simp [p]
  have qa : q a = (b - a) / 2 := by dsimp [q]; ring
  have qb : q b = -((b - a) / 2) := by dsimp [q]; ring
  change (∫ u in a..b, p u • f₂ u) = _
  rw [hb₁, hb₂, pa, pb, qa, qb]
  simp only [zero_smul, neg_smul, one_smul, intervalIntegral.integral_neg, smul_add]
  abel

end Masullo.PeanoCell

#print axioms Masullo.PeanoCell.trapezoid_error_eq_kernel
