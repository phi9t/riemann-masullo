module

public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.Tactic

/-! The terminal interval in the truncated Mellin row, and the cofinal exponent
calculation in the physical-mask estimate. -/

open Set MeasureTheory Real

public section

namespace MasulloSourceResolution

/-- The Laplace integral for the squared polynomial row. A zero of multiplicity k+1
produces the power 2*k+1 in the denominator. -/
theorem terminal_laplace (k : ℕ) {d : ℝ} (hd : 0 < d) :
    (∫ x : ℝ in Ioi 0, x^(2*k) * exp (-(2*d*x))) =
    (1/(2*d))^(2*k+1) * (2*k).factorial := by
  have h := Real.integral_rpow_mul_exp_neg_mul_Ioi
    (a := ((2*k : ℕ) : ℝ)+1) (r := 2*d) (by positivity) (by positivity)
  rw [add_sub_cancel_right, Real.Gamma_nat_eq_factorial, ← Nat.cast_succ] at h
  simpa only [Real.rpow_natCast] using h

/-- An explicit bound for the whole terminal half of the dual-row integral after x=R-t. -/
theorem terminal_window_le (k : ℕ) {s R d : ℝ} (hs : 0 ≤ s) (hR : 0 < R) (hd : 0 < d) :
    (∫ x : ℝ in Ioc 0 (R/2), exp (2*d*(R-x)) *
      (1+(R-x)^2)^(-s/2) * (x/R)^(2*k)) ≤
    (exp (2*d*R) * (1+(R/2)^2)^(-s/2) / R^(2*k)) *
      ((1/(2*d))^(2*k+1) * (2*k).factorial) := by
  let C := exp (2*d*R) * (1+(R/2)^2)^(-s/2) / R^(2*k)
  let g (x : ℝ) := x^(2*k) * exp (-(2*d*x))
  have hC : 0 ≤ C := by dsimp [C]; positivity
  have hgi : IntegrableOn g (Ioi 0) := by
    apply Integrable.of_integral_ne_zero
    rw [show (∫ x in Ioi 0, g x) = _ from terminal_laplace k hd]
    positivity
  have hi : Ioc (0:ℝ) (R/2) ⊆ Ioi 0 := fun _ hx ↦ hx.1
  have hcont : Continuous (fun x : ℝ ↦ (1+(R-x)^2)^(-s/2)) :=
    (show Continuous (fun x : ℝ ↦ 1+(R-x)^2) by fun_prop).rpow_const
      (fun t ↦ Or.inl (show 1+(R-t)^2 ≠ 0 by positivity))
  calc
    _ ≤ ∫ x in Ioc 0 (R/2), C*g x := by
      refine setIntegral_mono_on ?_ ((hgi.mono_set hi).const_mul C) measurableSet_Ioc ?_
      · exact (show Continuous (fun x : ℝ ↦ exp (2*d*(R-x)) *
          (1+(R-x)^2)^(-s/2) * (x/R)^(2*k)) by fun_prop).integrableOn_Icc.mono_set Ioc_subset_Icc_self
      · intro x hx
        have hw : (1+(R-x)^2)^(-s/2) ≤ (1+(R/2)^2)^(-s/2) :=
          Real.rpow_le_rpow_of_nonpos (by positivity)
            (by nlinarith [sq_nonneg (R/2-x), mul_nonneg hR.le (sub_nonneg.mpr hx.2)]) (by linarith)
        have he : exp (2*d*(R-x)) = exp (2*d*R) * exp (-(2*d*x)) := by
          rw [← Real.exp_add]; congr 1; ring
        rw [he, div_pow]
        dsimp only [C,g]
        calc
          _ ≤ exp (2*d*R) * exp (-(2*d*x)) * (1+(R/2)^2)^(-s/2) *
                (x^(2*k)/R^(2*k)) := by
                  have hx0 := hx.1.le
                  gcongr
          _ = _ := by ring
    _ ≤ ∫ x in Ioi 0, C*g x := by
      apply setIntegral_mono_set (hgi.const_mul C) _ (Filter.Eventually.of_forall hi)
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
      exact mul_nonneg hC (mul_nonneg (pow_nonneg hx.le _) (exp_pos _).le)
    _ = _ := by rw [integral_const_mul, show (∫ x in Ioi 0, g x) = _ from terminal_laplace k hd]

/-- A subinterval of length 1/(2d) also gives a matching lower order for the
terminal half. This bound applies at every natural multiplicity k+1. -/
theorem terminal_window_lower (k : ℕ) {s R d : ℝ} (hs : 0 ≤ s) (hR : 0 < R)
    (hd : 0 < d) (hscale : 2 ≤ d*R) :
    (1/(2*d)) * (exp (2*d*R-2) * (1+R^2)^(-s/2) * (1/(2*d)/R)^(2*k)) ≤
    ∫ x : ℝ in Ioc 0 (R/2), exp (2*d*(R-x)) * (1+(R-x)^2)^(-s/2) *
      (x/R)^(2*k) := by
  let f (x : ℝ) := exp (2*d*(R-x)) * (1+(R-x)^2)^(-s/2) * (x/R)^(2*k)
  let C := exp (2*d*R-2) * (1+R^2)^(-s/2) * (1/(2*d)/R)^(2*k)
  have hw : Continuous (fun x : ℝ ↦ (1+(R-x)^2)^(-s/2)) :=
    (show Continuous (fun x : ℝ ↦ 1+(R-x)^2) by fun_prop).rpow_const
      (fun t ↦ Or.inl (show 1+(R-t)^2 ≠ 0 by positivity))
  have hf : Continuous f := by unfold f; fun_prop
  have hsub : Ioc (1/(2*d)) (1/d) ⊆ Ioc (0:ℝ) (R/2) := by
    intro x hx
    exact ⟨lt_trans (by positivity) hx.1,hx.2.trans ((div_le_iff₀ hd).mpr (by nlinarith))⟩
  have hlen : 1/d - 1/(2*d) = 1/(2*d) := by field_simp; ring
  calc
    _ = ∫ _ : ℝ in Ioc (1/(2*d)) (1/d), C := by
      rw [setIntegral_const,Measure.real,Real.volume_Ioc,ENNReal.toReal_ofReal (by rw [hlen]; positivity), smul_eq_mul,hlen]
    _ ≤ ∫ x in Ioc (1/(2*d)) (1/d), f x := by
      refine setIntegral_mono_on (integrableOn_const ?_) (hf.integrableOn_Icc.mono_set Ioc_subset_Icc_self) measurableSet_Ioc ?_
      · simp
      · intro x hx
        obtain ⟨hx0,hxR⟩ := hsub hx
        have hdx : x*d ≤ 1 := (le_div_iff₀ hd).mp hx.2
        have he : exp (2*d*R-2) ≤ exp (2*d*(R-x)) := Real.exp_le_exp.mpr (by nlinarith)
        have hp : (1+R^2)^(-s/2) ≤ (1+(R-x)^2)^(-s/2) :=
          Real.rpow_le_rpow_of_nonpos (by positivity)
            (by nlinarith [mul_nonneg hx0.le (show 0 ≤ 2*R-x by linarith)]) (by linarith)
        dsimp only [C,f]
        gcongr
        exact hx.1.le
    _ ≤ _ := by
      apply setIntegral_mono_set (hf.integrableOn_Icc.mono_set Ioc_subset_Icc_self) _ (Filter.Eventually.of_forall hsub)
      filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
      have hx0 := hx.1.le
      dsimp [f]
      positivity

/-- The terminal integral has this explicit two-sided scale uniformly in R and d.
The squared polynomial contributes 2k powers and the width contributes one more. -/
theorem terminal_window_two_sided (k : ℕ) {s R d : ℝ} (hs : 0 ≤ s) (hR : 0 < R)
    (hd : 0 < d) (hscale : 2 ≤ d*R) :
    let B := exp (2*d*R) * (1+R^2)^(-s/2) * (1/(2*d)/R)^(2*k) / (2*d)
    let I := ∫ x : ℝ in Ioc 0 (R/2), exp (2*d*(R-x)) * (1+(R-x)^2)^(-s/2) *
      (x/R)^(2*k)
    exp (-2) * B ≤ I ∧ I ≤ 4^(s/2) * (2*k).factorial * B := by
  intro B I
  constructor
  · apply le_trans _ (terminal_window_lower k hs hR hd hscale)
    rw [show 2*d*R-2 = -(2:ℝ) + 2*d*R by ring,Real.exp_add]
    dsimp only [B]
    apply le_of_eq
    ring
  · apply (terminal_window_le k hs hR hd).trans
    have hw : (1+(R/2)^2)^(-s/2) ≤ 4^(s/2) * (1+R^2)^(-s/2) := by
      have hsmall : 0 < (1+R^2)/4 := by positivity
      have h := Real.rpow_le_rpow_of_nonpos hsmall (show (1+R^2)/4 ≤ 1+(R/2)^2 by nlinarith)
        (show -s/2 ≤ 0 by linarith)
      rw [Real.div_rpow (by positivity) (by positivity)] at h
      have hid : (1+R^2)^(-s/2) / 4^(-s/2) = 4^(s/2) * (1+R^2)^(-s/2) := by
        rw [div_eq_mul_inv, ← Real.rpow_neg (by norm_num : (0:ℝ) ≤ 4), show -(-s/2)=s/2 by ring,mul_comm]
      exact h.trans_eq hid
    dsimp only [B]
    calc
      _ ≤ (exp (2*d*R) * (4^(s/2)*(1+R^2)^(-s/2)) / R^(2*k)) *
          ((1/(2*d))^(2*k+1) * (2*k).factorial) := by gcongr
      _ = _ := by rw [pow_succ, div_pow (1/(2*d)) R]; ring

/-- On a superlinear aperture path, an arbitrarily high polynomial moment beats both
the prime-growth cost and any prescribed inverse power of the aperture. -/
theorem cofinal_gate_exponent {a N J : ℝ} (ha : 1 < a) (hJ : 0 ≤ J) :
    ∃ L : ℕ, J+1 < L ∧ ∀ {Y T : ℝ}, 0 ≤ Y → (1+Y)^a ≤ T →
      (1+Y)^((L:ℝ)+J) * (1+T)^(J+1-L) ≤ (1+T)^(-N) := by
  obtain ⟨L,hL⟩ := exists_nat_gt (max (J+1) ((a*(J+1+N)+J)/(a-1)))
  have hL1 := lt_of_le_of_lt (le_max_left _ _) hL
  have hL2 := (div_lt_iff₀ (sub_pos.mpr ha)).mp (lt_of_le_of_lt (le_max_right _ _) hL)
  refine ⟨L,hL1,?_⟩
  intro Y T hY hT
  have h0 : 0 < 1+Y := by linarith
  have hT0 := (Real.rpow_pos_of_pos h0 a).trans_le hT
  have ha0 : 0 < a := by linarith
  have hp : 0 ≤ ((L:ℝ)+J)/a := by positivity
  have he : ((L:ℝ)+J)/a + (J+1-L) ≤ -N := by
    have : ((L:ℝ)+J)/a ≤ -N-(J+1-L) := (div_le_iff₀ ha0).mpr (by nlinarith)
    linarith
  calc
    _ = ((1+Y)^a)^(((L:ℝ)+J)/a) * (1+T)^(J+1-L) := by
      rw [← Real.rpow_mul h0.le]
      congr 2
      field_simp
    _ ≤ (1+T)^(((L:ℝ)+J)/a) * (1+T)^(J+1-L) := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      exact Real.rpow_le_rpow (by positivity) (by linarith) hp
    _ ≤ _ := by
      rw [← Real.rpow_add (by linarith : 0 < 1+T)]
      exact Real.rpow_le_rpow_of_exponent_le (by linarith) he

end MasulloSourceResolution
