module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.ProjectionEstimate
public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.SourceWindow

/-! Transfer of frequency-tail estimates through convolution and a spatial plateau. -/
open scoped InnerProductSpace
public section

namespace MasulloSourceResolution

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- A contractive spatial mask preserving the convolved probe transmits the
frequency error with just the norm of the convolution operator. -/
theorem ordered_gate_error (M C : H →L[ℂ] H) (u v : H)
    (hM : ‖M‖ ≤ 1) (hfix : M (C u) = C u) :
    ‖M (C v) - C u‖ ≤ ‖C‖ * ‖v-u‖ := by
  have hh : M (C v) - C u = M (C (v-u)) := by rw [map_sub,map_sub,hfix]
  rw [hh]
  calc
    _ ≤ ‖M‖ * ‖C (v-u)‖ := M.le_opNorm _
    _ ≤ 1 * ‖C (v-u)‖ := mul_le_mul_of_nonneg_right hM (norm_nonneg _)
    _ = _ := one_mul _
    _ ≤ _ := C.le_opNorm _

/-- An all-orders frequency-tail estimate gives an arbitrary inverse power on
T ≥ (1+Y)^a. The norm bound is propagated in physical operator order. -/
theorem cofinal_ordered_gate_bound {a J : ℝ} (ha : 1 < a) (hJ : 0 ≤ J)
    (C : H →L[ℂ] H) (u : H) (v : ℝ → ℝ → H) (M : ℝ → H →L[ℂ] H)
    (hm : ∀ T, ‖M T‖ ≤ 1) (hfix : ∀ T, 1 ≤ T → M T (C u) = C u)
    (htail : ∀ L : ℕ, J+1 < L → ∃ K : ℝ, 0 ≤ K ∧ ∀ Y T : ℝ,
      0 ≤ Y → (1+Y)^a ≤ T →
      ‖v Y T - u‖ ≤ K * ((1+Y)^((L:ℝ)+J) * (1+T)^(J+1-L))) (N : ℝ) :
    ∃ D : ℝ, 0 ≤ D ∧ ∀ Y T : ℝ, 0 ≤ Y → (1+Y)^a ≤ T →
      ‖M T (C (v Y T)) - C u‖ ≤ D*(1+T)^(-N) := by
  obtain ⟨L,hL,hexp⟩ := cofinal_gate_exponent (N := N) ha hJ
  obtain ⟨K,hK,ht⟩ := htail L hL
  refine ⟨‖C‖*K,mul_nonneg (norm_nonneg _) hK,?_⟩
  intro Y T hY hT
  have hT1 := (Real.one_le_rpow (by linarith : 1 ≤ 1+Y) (by linarith : 0 ≤ a)).trans hT
  calc
    _ ≤ ‖C‖ * ‖v Y T-u‖ := ordered_gate_error _ _ _ _ (hm T) (hfix T hT1)
    _ ≤ ‖C‖ * (K * ((1+Y)^((L:ℝ)+J) * (1+T)^(J+1-L))) :=
      mul_le_mul_of_nonneg_left (ht Y T hY hT) (norm_nonneg _)
    _ ≤ ‖C‖ * (K * (1+T)^(-N)) := mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left (hexp hY hT) hK) (norm_nonneg _)
    _ = _ := by ring

end MasulloSourceResolution
