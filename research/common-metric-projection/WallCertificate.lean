module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Lower bounds from a dual observation at a finite source wall

The application takes `F` to be the regularized finite theta projection and
`D` to be the defect of the prescribed physical source space. The hypotheses
below expose every estimate that must be supplied by that application.
-/

public section

namespace Masullo.WallCertificate

open scoped InnerProductSpace

variable {H G V : Type*}
variable [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable [NormedAddCommGroup G] [NormedSpace ℂ G]
variable [NormedAddCommGroup V] [NormedSpace ℂ V]

/-- Testing the Tikhonov normal equation on the solution gives the sharp
residual bound, including the factor (1/2). -/
theorem residual_norm_of_energy_identity
    (D : H →L[ℂ] G) (F : H →L[ℂ] H) {ε : ℝ} (hε : 0 ≤ ε)
    (henergy : ∀ x, ‖D (F x)‖ ^ 2 =
      ε * ((⟪F x, x⟫_ℂ).re - ‖F x‖ ^ 2)) :
    ‖D.comp F‖ ≤ Real.sqrt ε / 2 := by
  apply (D.comp F).opNorm_le_bound (by positivity)
  intro x
  change ‖D (F x)‖ ≤ Real.sqrt ε / 2 * ‖x‖
  apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
  rw [mul_pow, div_pow, Real.sq_sqrt hε]
  have hc : (⟪F x, x⟫_ℂ).re ≤ ‖F x‖ * ‖x‖ := re_inner_le_norm (𝕜 := ℂ) _ _
  nlinarith only [henergy x, mul_le_mul_of_nonneg_left hc hε,
    mul_nonneg hε (sq_nonneg (2 * ‖F x‖ - ‖x‖))]

/-- A wall moment bound gives an upper bound for the part of its wide Riesz
representer that survives a self-adjoint regularizer. -/
theorem regularized_witness_bound
    (D : H →L[ℂ] G) (F : H →L[ℂ] H) (r : H) (K a ε : ℝ)
    (hK : 0 ≤ K) (ha : 0 ≤ a)
    (hsym : ∀ x y, ⟪F x, y⟫_ℂ = ⟪x, F y⟫_ℂ)
    (hF : ‖F‖ ≤ 1) (hDF : ‖D.comp F‖ ≤ Real.sqrt ε / 2)
    (hwall : ∀ x, ‖⟪x, r⟫_ℂ‖ ≤ K * ‖D x‖ + a * ‖x‖) :
    ‖F r‖ ≤ K * (Real.sqrt ε / 2) + a := by
  have htest := hwall (F (F r))
  rw [hsym, inner_self_eq_norm_sq_to_K] at htest
  simp only [norm_pow, RCLike.norm_ofReal, abs_of_nonneg (norm_nonneg _)] at htest
  have hd : ‖D (F (F r))‖ ≤ Real.sqrt ε / 2 * ‖F r‖ := by
    exact ((D.comp F).le_opNorm (F r)).trans
      (mul_le_mul_of_nonneg_right hDF (norm_nonneg _))
  have hf : ‖F (F r)‖ ≤ ‖F r‖ := by
    simpa using ((F.le_opNorm (F r)).trans
      (mul_le_mul_of_nonneg_right hF (norm_nonneg _)))
  have hh := htest.trans (add_le_add (mul_le_mul_of_nonneg_left hd hK)
    (mul_le_mul_of_nonneg_left hf ha))
  by_cases hz : ‖F r‖ = 0
  · rw [hz]
    positivity
  · have hp := lt_of_le_of_ne (norm_nonneg (F r)) (Ne.symm hz)
    exact (mul_le_mul_iff_left₀ hp).mp (by nlinarith only [hh])

/-- A surviving target observation forces a nonzero operator-norm error for
every finite regularizer that suppresses the chosen witness. -/
theorem observable_lower_bound
    (T : H →L[ℂ] V) (F O : H →L[ℂ] H) (r : H) (b : ℝ)
    (hwitness : ‖F r‖ ≤ b) :
    ‖T (O r)‖ - ‖T‖ * b ≤ ‖T.comp (O - F)‖ * ‖r‖ := by
  have hdiff : T (O r) = (T.comp (O - F)) r + T (F r) := by simp
  calc
    ‖T (O r)‖ - ‖T‖ * b ≤ ‖(T.comp (O - F)) r‖ + ‖T (F r)‖ - ‖T‖ * b := by
      apply sub_le_sub_right
      calc
        ‖T (O r)‖ = ‖(T.comp (O - F)) r + T (F r)‖ := congrArg norm hdiff
        _ ≤ _ := norm_add_le _ _
    _ ≤ ‖T.comp (O - F)‖ * ‖r‖ := by
      have h₁ := (T.comp (O - F)).le_opNorm r
      have h₂ := (T.le_opNorm (F r)).trans
        (mul_le_mul_of_nonneg_left hwitness (norm_nonneg _))
      linarith

end Masullo.WallCertificate

#print axioms Masullo.WallCertificate.residual_norm_of_energy_identity
#print axioms Masullo.WallCertificate.regularized_witness_bound
#print axioms Masullo.WallCertificate.observable_lower_bound
