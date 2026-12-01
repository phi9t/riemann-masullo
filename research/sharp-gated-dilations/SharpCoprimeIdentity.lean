module

public import Mathlib.NumberTheory.ArithmeticFunction.Moebius

/-! # The exact finite coprimality filter at a sharp endpoint

Möbius inversion on the common divisors of `n` and `Q` expands the
coprimality condition before taking norms. The inclusive upper endpoint
is present on both sides, also when it is a multiple of a divisor of `Q`.
-/

public section

open scoped BigOperators

namespace Masullo.SharpCeiling

/-- Möbius weights of the common divisors give the coprimality indicator. -/
theorem sum_moebius_common_divisors {R : Type*} [Ring R] (n Q : ℕ) (hQ : Q ≠ 0) :
    ∑ d ∈ Q.divisors.filter (fun d => d ∣ n), (ArithmeticFunction.moebius d : R) =
      if n.Coprime Q then 1 else 0 := by
  classical
  have hg : n.gcd Q ≠ 0 := by
    intro h
    exact hQ (by simpa [h] using Nat.gcd_dvd_right n Q)
  have hdiv : Q.divisors.filter (fun d => d ∣ n) = (n.gcd Q).divisors := by
    ext d
    simp [Nat.mem_divisors, hQ, hg, Nat.dvd_gcd_iff, and_comm]
  rw [hdiv]
  change (∑ d ∈ (n.gcd Q).divisors, (ArithmeticFunction.moebius : ArithmeticFunction R) d) = _
  rw [← ArithmeticFunction.coe_mul_zeta_apply, ArithmeticFunction.coe_moebius_mul_coe_zeta,
    ArithmeticFunction.one_apply]

/-- Finite Möbius inversion for arbitrary ring-valued weights on `1 ≤ n ≤ N`.
No squarefreeness is needed; in particular this applies to any squarefree
prime-removal modulus and to complex Dirichlet-polynomial coefficients. -/
theorem sum_coprime_Icc_eq_sum_moebius {R : Type*} [Ring R] (N Q : ℕ) (hQ : Q ≠ 0)
    (f : ℕ → R) :
    ∑ n ∈ (Finset.Icc 1 N).filter (fun n => n.Coprime Q), f n =
      ∑ d ∈ Q.divisors, (ArithmeticFunction.moebius d : R) *
        ∑ n ∈ (Finset.Icc 1 N).filter (fun n => d ∣ n), f n := by
  classical
  rw [Finset.sum_filter]
  calc
    _ = ∑ n ∈ Finset.Icc 1 N, ∑ d ∈ Q.divisors,
          if d ∣ n then (ArithmeticFunction.moebius d : R) * f n else 0 := by
      apply Finset.sum_congr rfl
      intro n _
      rw [← Finset.sum_filter, ← Finset.sum_mul, sum_moebius_common_divisors n Q hQ]
      by_cases hn : n.Coprime Q <;> simp [hn]
    _ = _ := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro d _
      rw [← Finset.sum_filter, Finset.mul_sum]

end Masullo.SharpCeiling

#print axioms Masullo.SharpCeiling.sum_moebius_common_divisors
#print axioms Masullo.SharpCeiling.sum_coprime_Icc_eq_sum_moebius
