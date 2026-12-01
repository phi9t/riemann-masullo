module

public import Mathlib.Analysis.SpecialFunctions.Log.Summable
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith

/-! # Interpolation of the sharp arithmetic endpoint error

In logarithmic coordinates `m = log M` and `u = log d`, the elementary
zeta remainder for a single divisor is bounded by a constant times the
smaller of two exponential terms. Interpolation keeps track of both
the ceiling saving and the positive exponent in the finite divisor sum.
-/

public section

open scoped BigOperators

namespace Masullo.SharpCeiling

/-- Logarithmic form of sharp endpoint interpolation, including equality at
the integer cutoff. -/
theorem min_exp_le_interpolated (m u σ ε : ℝ) (hε : 0 ≤ ε) (hσε : ε ≤ σ) :
    min (Real.exp (-σ * u)) (Real.exp (-σ * m)) ≤
      Real.exp (-ε * m) * Real.exp (-(σ - ε) * u) := by
  rw [← Real.exp_add]
  by_cases hum : u ≤ m
  · apply (min_le_right _ _).trans
    apply Real.exp_le_exp.mpr
    nlinarith [mul_nonneg (sub_nonneg.mpr hσε) (sub_nonneg.mpr hum)]
  · apply (min_le_left _ _).trans
    apply Real.exp_le_exp.mpr
    nlinarith [mul_nonneg hε (sub_nonneg.mpr (le_of_not_ge hum))]

/-- A signed finite divisor remainder keeps the same interpolated envelope.
The terms may be complex and already include the Möbius sign. -/
theorem norm_sum_le_interpolated {ι : Type*} (S : Finset ι)
    (u : ι → ℝ) (error : ι → ℂ) (m σ ε C : ℝ)
    (hε : 0 ≤ ε) (hσε : ε ≤ σ) (hC : 0 ≤ C)
    (herror : ∀ i ∈ S, ‖error i‖ ≤
      C * min (Real.exp (-σ * u i)) (Real.exp (-σ * m))) :
    ‖∑ i ∈ S, error i‖ ≤
      (C * Real.exp (-ε * m)) * ∑ i ∈ S, Real.exp (-(σ - ε) * u i) := by
  calc
    _ ≤ ∑ i ∈ S, ‖error i‖ := norm_sum_le _ _
    _ ≤ ∑ i ∈ S, (C * Real.exp (-ε * m)) * Real.exp (-(σ - ε) * u i) := by
      apply Finset.sum_le_sum
      intro i hi
      rw [mul_assoc]
      exact (herror i hi).trans (mul_le_mul_of_nonneg_left
        (min_exp_le_interpolated m (u i) σ ε hε hσε) hC)
    _ = _ := (Finset.mul_sum ..).symm

end Masullo.SharpCeiling

#print axioms Masullo.SharpCeiling.min_exp_le_interpolated
#print axioms Masullo.SharpCeiling.norm_sum_le_interpolated
