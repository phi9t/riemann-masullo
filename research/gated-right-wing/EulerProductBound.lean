module

public import Mathlib.Analysis.SpecialFunctions.Log.Summable
public import Mathlib.Analysis.Normed.Ring.Basic
public import Mathlib.Analysis.Complex.Basic

/-! # A finite Euler product estimate
The bound used on the shifted positive Mellin line is independent of the
product of the primes. The input is the sum of the magnitudes of the local
Euler factors, which is estimated separately by prime counting. -/

public section
open scoped BigOperators
namespace Masullo.GateLedger

/-- The modulus of a finite product of Euler factors is bounded by the
exponential of the sum of their magnitudes. -/
theorem norm_one_sub_prod_le_exp_sum {ι : Type*} (S : Finset ι) (z : ι → ℂ) :
    ‖∏ i ∈ S, (1 - z i)‖ ≤ Real.exp (∑ i ∈ S, ‖z i‖) := by
  calc
    _ ≤ ∏ i ∈ S, ‖1 - z i‖ := Finset.norm_prod_le _ _
    _ ≤ ∏ i ∈ S, (1 + ‖z i‖) := by
      apply Finset.prod_le_prod₀ (fun i _ ↦ norm_nonneg _)
      intro i hi
      simpa using norm_sub_le (1 : ℂ) (z i)
    _ ≤ _ := Real.prod_one_add_le_exp_sum _ (fun i ↦ norm_nonneg _)

end Masullo.GateLedger

#print axioms Masullo.GateLedger.norm_one_sub_prod_le_exp_sum
