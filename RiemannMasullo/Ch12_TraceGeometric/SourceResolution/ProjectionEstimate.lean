module

public import Mathlib.Analysis.InnerProductSpace.Projection.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Tactic

/-! Signed source projection estimates for a normalized bounded Mellin row. -/

open scoped InnerProductSpace

public section

namespace MasulloSourceResolution

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable (L G : Submodule ℂ H) [L.HasOrthogonalProjection] [G.HasOrthogonalProjection]

/-- The signed quadratic form is the difference of the two squared residuals. -/
theorem projection_discrepancy (x : H) :
    (⟪x, (L.starProjection - G.starProjection) x⟫_ℂ).re =
      ‖x - G.starProjection x‖ ^ 2 - ‖x - L.starProjection x‖ ^ 2 := by
  have residual (K : Submodule ℂ H) [K.HasOrthogonalProjection] :
      (⟪x, x - K.starProjection x⟫_ℂ).re = ‖x - K.starProjection x‖ ^ 2 := by
    have hz := inner_eq_zero_symm.mp
      (Submodule.starProjection_inner_eq_zero (K := K) x _ (K.starProjection_apply_mem x))
    calc
      _ = (⟪x - K.starProjection x, x - K.starProjection x⟫_ℂ).re := by
        rw [inner_sub_left, hz, sub_zero]
      _ = _ := inner_self_eq_norm_sq (𝕜 := ℂ) _
  have hv : (L.starProjection - G.starProjection) x =
      (x - G.starProjection x) - (x - L.starProjection x) := by
    change L.starProjection x - G.starProjection x = _
    abel
  rw [hv, inner_sub_right, Complex.sub_re, residual, residual]

/-- A moment of norm squared at most B gives the signed bound on any local probe,
including a probe with nonzero local approximation error. -/
theorem normalized_row_bound (row : H →L[ℂ] ℂ) (x : H) (B : ℝ) (hB : 0 < B)
    (hrow : ‖row‖ ^ 2 ≤ B) (hn : row x = 1) (hG : G ≤ row.ker) :
    1 / B - ‖x - L.starProjection x‖ ^ 2 ≤
      (⟪x, (L.starProjection - G.starProjection) x⟫_ℂ).re := by
  have hz : row (G.starProjection x) = 0 := hG (G.starProjection_apply_mem x)
  have hh := row.le_opNorm (x - G.starProjection x)
  rw [map_sub, hz, hn, sub_zero, norm_one] at hh
  have hh2 := mul_self_le_mul_self (by norm_num : (0:ℝ) ≤ 1) hh
  have hh3 := mul_le_mul_of_nonneg_right hrow (sq_nonneg ‖x - G.starProjection x‖)
  rw [projection_discrepancy]
  apply sub_le_sub_right
  apply (div_le_iff₀ hB).2
  nlinarith [hh2, hh3]

private theorem norm_projection_difference (z : H) :
    ‖(L.starProjection - G.starProjection) z‖ ≤ 2 * ‖z‖ := by
  calc
    _ ≤ ‖L.starProjection z‖ + ‖G.starProjection z‖ := norm_sub_le _ _
    _ ≤ ‖z‖ + ‖z‖ := add_le_add (L.norm_starProjection_apply_le _) (G.norm_starProjection_apply_le _)
    _ = _ := by ring

/-- Moving the observed input by e costs at most twice the probe norm times ‖e‖. -/
theorem mixed_projection_lower (x y : H) :
    (⟪x, (L.starProjection - G.starProjection) x⟫_ℂ).re - 2 * ‖x‖ * ‖y-x‖ ≤
    (⟪x, (L.starProjection - G.starProjection) y⟫_ℂ).re := by
  let D := L.starProjection - G.starProjection
  have he := (Complex.re_le_norm (⟪x,D (x-y)⟫_ℂ)).trans (norm_inner_le_norm _ _)
  have hb := mul_le_mul_of_nonneg_left (norm_projection_difference L G (x-y)) (norm_nonneg x)
  change (⟪x,D x⟫_ℂ).re - _ ≤ (⟪x,D y⟫_ℂ).re
  rw [map_sub, inner_sub_right, Complex.sub_re] at he
  change ‖x‖ * ‖D (x-y)‖ ≤ _ at hb
  rw [map_sub, norm_sub_rev x y] at hb
  linarith

/-- Approximating the probe on both sides of the measurement. -/
theorem quadratic_projection_lower (x y : H) :
    (⟪x, (L.starProjection - G.starProjection) x⟫_ℂ).re -
      2 * (‖x‖ + ‖y‖) * ‖y-x‖ ≤
    (⟪y, (L.starProjection - G.starProjection) y⟫_ℂ).re := by
  let D := L.starProjection - G.starProjection
  have h1 := mixed_projection_lower L G x y
  have h2 := (Complex.re_le_norm (⟪x-y,D y⟫_ℂ)).trans (norm_inner_le_norm _ _)
  have h3 := mul_le_mul_of_nonneg_left (norm_projection_difference L G y) (norm_nonneg (x-y))
  change ‖x-y‖ * ‖D y‖ ≤ _ at h3
  rw [inner_sub_left, Complex.sub_re, norm_sub_rev] at h2
  rw [norm_sub_rev] at h3
  change (⟪x,D x⟫_ℂ).re - _ ≤ (⟪y,D y⟫_ℂ).re
  change (⟪x,D x⟫_ℂ).re - _ ≤ (⟪x,D y⟫_ℂ).re at h1
  linarith

end MasulloSourceResolution
