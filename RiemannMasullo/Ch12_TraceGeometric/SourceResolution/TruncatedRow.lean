module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
public import Mathlib.Tactic

/-! The multiplicity-sensitive polynomial row against a tilted log profile. -/
@[expose] public noncomputable section
open Filter MeasureTheory Set
open scoped Topology BigOperators

namespace MasulloSourceResolution

/-- The input g is the tilted profile e^(zt)v(t). -/
def truncatedRow (k : ℕ) (R : ℝ) (g : ℝ → ℂ) : ℂ :=
  ∫ t in Iic R, (1 - (t:ℂ)/R)^k * g t

private theorem binomial_integral (k : ℕ) (p : ℂ) (g : ℝ → ℂ)
    (hi : ∀ j ≤ k, Integrable (fun t : ℝ ↦ (t:ℂ)^j * g t)) :
    (∫ t : ℝ, (1+p*t)^k * g t) =
    ∑ j ∈ Finset.range (k+1), (k.choose j : ℂ)*p^j * ∫ t : ℝ, (t:ℂ)^j * g t := by
  have point (t : ℝ) : (1+p*t)^k * g t =
      ∑ j ∈ Finset.range (k+1), ((k.choose j : ℂ)*p^j) * ((t:ℂ)^j * g t) := by
    rw [add_comm,add_pow,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j hj
    rw [mul_pow,one_pow]
    ring
  simp_rw [point]
  rw [integral_finsetSum _ (fun j hj ↦ (hi j (by simpa using Finset.mem_range.mp hj)).const_mul _)]
  simp only [integral_const_mul]

/-- A polynomial moment row of degree k vanishes on any source supported below R
whose first k+1 tilted moments vanish. This includes the zeroth moment. -/
theorem truncatedRow_eq_zero (k : ℕ) (R : ℝ) (g : ℝ → ℂ)
    (hs : ∀ t, R < t → g t = 0)
    (hi : ∀ j ≤ k, Integrable (fun t : ℝ ↦ (t:ℂ)^j * g t))
    (hz : ∀ j ≤ k, (∫ t : ℝ, (t:ℂ)^j * g t) = 0) : truncatedRow k R g = 0 := by
  unfold truncatedRow
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero (fun t ht ↦ by simp [hs t (lt_of_not_ge ht)])]
  have hp (t : ℝ) : 1 - (t:ℂ)/R = 1 + (-((R:ℂ)⁻¹))*t := by ring
  simp_rw [hp]
  rw [binomial_integral k _ g hi]
  apply Finset.sum_eq_zero
  intro j hj
  rw [hz _ (by simpa using Finset.mem_range.mp hj),mul_zero]

/-- On a target with fixed upper support, the same truncated row converges to
the full zeroth moment as the source radius grows. -/
theorem truncatedRow_tendsto (k : ℕ) {r : ℝ} (g : ℝ → ℂ)
    (hs : ∀ t, r < t → g t = 0)
    (hi : ∀ j ≤ k, Integrable (fun t : ℝ ↦ (t:ℂ)^j * g t)) :
    Tendsto (fun R ↦ truncatedRow k R g) atTop (𝓝 (∫ t, g t)) := by
  let P (p : ℂ) := ∑ j ∈ Finset.range (k+1), (k.choose j : ℂ)*p^j * ∫ t : ℝ, (t:ℂ)^j * g t
  have hc : Continuous P := by unfold P; fun_prop
  have hp0 : P 0 = ∫ t, g t := by
    rw [show P 0 = _ from (binomial_integral k 0 g hi).symm]
    simp
  have hlim : Tendsto (fun R : ℝ ↦ -((R:ℂ)⁻¹)) atTop (𝓝 (0:ℂ)) := by
    simpa using (Complex.continuous_ofReal.continuousAt.tendsto.comp
      (tendsto_inv_atTop_zero (𝕜 := ℝ))).neg
  rw [← hp0]
  apply (hc.continuousAt.tendsto.comp hlim).congr'
  filter_upwards [eventually_ge_atTop r] with R hR
  change P _ = truncatedRow k R g
  unfold truncatedRow
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero (fun t ht ↦ by simp [hs t (hR.trans_lt (lt_of_not_ge ht))])]
  have hp (t : ℝ) : 1 - (t:ℂ)/R = 1 + (-((R:ℂ)⁻¹))*t := by ring
  simp_rw [hp,binomial_integral k _ g hi]
  rfl

end MasulloSourceResolution
