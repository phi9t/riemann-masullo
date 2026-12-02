module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.SourceWindow
public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-! Uniform control of the whole positive wing of the truncated Mellin row. -/
@[expose] public noncomputable section
open MeasureTheory Real Set
namespace MasulloSourceResolution

private def w (s t : ℝ) := (1+t^2)^(-s/2)
private theorem wc (s : ℝ) : Continuous (w s) :=
  (show Continuous (fun t : ℝ ↦ 1+t^2) by fun_prop).rpow_const
    (fun t ↦ Or.inl (show 1+t^2 ≠ 0 by positivity))

private theorem weight_move {s R d t : ℝ} (hs : 0 ≤ s) (hR : 0 < R)
    (hd : 0 < d) (hU : 1 ≤ d*R) (hdt : 1 ≤ d*t) :
    w s t ≤ (d*R)^s * w s R := by
  let U := d*R
  have hU0 : 0 < U := mul_pos hd hR
  have hRt : R ≤ U*t := by dsimp [U]; nlinarith [mul_le_mul_of_nonneg_left hdt hR.le]
  have hr : 1+R^2 ≤ U^2*(1+t^2) := by
    have hone : 1 ≤ U^2 := by change 1 ≤ U at hU; nlinarith
    nlinarith [pow_le_pow_left₀ hR.le hRt 2]
  have hp := Real.rpow_le_rpow_of_nonpos (by positivity : 0 < 1+R^2) hr (by linarith : -s/2 ≤ 0)
  rw [Real.mul_rpow (sq_nonneg U) (by positivity), ← Real.rpow_natCast_mul hU0.le] at hp
  rw [show ((2:ℕ):ℝ)*(-s/2) = -s by norm_num; ring, Real.rpow_neg hU0.le] at hp
  change w s t ≤ U^s * w s R
  exact (inv_mul_le_iff₀ (Real.rpow_pos_of_pos hU0 s)).mp hp

private def wing (k : ℕ) (s d R t : ℝ) :=
  exp (2*d*t) * w s t * (1-t/R)^(2*k)

private theorem wing_cont (k : ℕ) (s d R : ℝ) : Continuous (wing k s d R) := by
  unfold wing
  exact ((by fun_prop : Continuous (fun t : ℝ ↦ exp (2*d*t))).mul (wc s)).mul
    (by fun_prop)

/-- Before the midpoint, the contribution of the geometric weight can be bounded
by its fixed total mass plus a single scalar at the moving scale dR. -/
theorem initial_window_le (k : ℕ) {s d R : ℝ} (hs : 1 < s) (hd : 0 < d)
    (hR : 0 < R) (hU : 2 ≤ d*R) :
    (∫ t : ℝ in Ioc 0 (R/2), exp (2*d*t)*(1+t^2)^(-s/2)*(1-t/R)^(2*k)) ≤
    exp 2 * (∫ t : ℝ, (1+t^2)^(-s/2)) +
      R * exp (d*R) * (d*R)^s * (1+R^2)^(-s/2) := by
  have hi : Integrable (w s) := by
    change Integrable (fun t : ℝ ↦ (1+t^2)^(-s/2))
    simpa [Real.norm_eq_abs,sq_abs] using
      integrable_rpow_neg_one_add_norm_sq (E := ℝ) (μ := volume) (r := s) (by simpa)
  let D := exp (d*R) * (d*R)^s * w s R
  have hD : 0 ≤ D := by dsimp [D,w]; positivity
  have htbound (t : ℝ) (ht : t ∈ Ioc 0 (R/2)) :
      wing k s d R t ≤ exp 2*w s t + D := by
    obtain ⟨ht0,ht1⟩ := ht
    have h01 : 0 ≤ 1-t/R := sub_nonneg.mpr ((div_le_one hR).mpr (by linarith))
    have hz : (1-t/R)^(2*k) ≤ 1 := pow_le_one₀ h01 (by have := div_nonneg ht0.le hR.le; linarith)
    have hw0 : 0 ≤ w s t := by unfold w; positivity
    apply (mul_le_of_le_one_right (mul_nonneg (exp_pos _).le hw0) hz).trans
    by_cases h : d*t ≤ 1
    · exact (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr (by linarith : 2*d*t ≤ 2)) hw0).trans (le_add_of_nonneg_right hD)
    · have h1 := weight_move (show 0 ≤ s by linarith) hR hd (by linarith) (le_of_lt (lt_of_not_ge h))
      have he : exp (2*d*t) ≤ exp (d*R) := Real.exp_le_exp.mpr (by nlinarith [mul_le_mul_of_nonneg_left ht1 hd.le])
      have h2 : exp (2*d*t)*w s t ≤ D := by
        exact (mul_le_mul he h1 hw0 (exp_pos _).le).trans_eq (mul_assoc _ _ _).symm
      exact h2.trans (le_add_of_nonneg_left (mul_nonneg (exp_pos _).le hw0))
  have hconst : IntegrableOn (fun _ : ℝ ↦ D) (Ioc (0:ℝ) (R/2)) := integrableOn_const (by simp)
  change (∫ t in Ioc 0 (R/2), wing k s d R t) ≤ _
  calc
    _ ≤ ∫ t in Ioc 0 (R/2), (exp 2*w s t + D) := setIntegral_mono_on
      ((wing_cont k s d R).integrableOn_Icc.mono_set Ioc_subset_Icc_self)
      ((hi.const_mul _).integrableOn.add hconst) measurableSet_Ioc htbound
    _ = exp 2*(∫ t in Ioc 0 (R/2), w s t) + (R/2)*D := by
      rw [integral_add (hi.const_mul _).integrableOn hconst,integral_const_mul,setIntegral_const,
        Measure.real,Real.volume_Ioc,sub_zero,ENNReal.toReal_ofReal (by positivity),smul_eq_mul]
    _ ≤ _ := by
      have hw : (∫ t in Ioc 0 (R/2), w s t) ≤ ∫ t, w s t := by
        apply setIntegral_le_integral hi
        exact Filter.Eventually.of_forall (fun t ↦ by unfold w; positivity)
      change _ ≤ exp 2*(∫ t, w s t) + R*exp (d*R)*(d*R)^s*w s R
      rw [show R*exp (d*R)*(d*R)^s*w s R = R*D by dsimp [D]; ring]
      exact add_le_add (mul_le_mul_of_nonneg_left hw (exp_pos _).le)
        (mul_le_mul_of_nonneg_right (by linarith) hD)

private theorem split_wing (k : ℕ) (s d : ℝ) {R : ℝ} (hR : 0 < R) :
    (∫ t in Ioc 0 R, wing k s d R t) =
    (∫ t in Ioc 0 (R/2), wing k s d R t) +
    ∫ x : ℝ in Ioc 0 (R/2), exp (2*d*(R-x)) * (1+(R-x)^2)^(-s/2) * (x/R)^(2*k) := by
  let F := wing k s d R
  have hc := wing_cont k s d R
  have adj := intervalIntegral.integral_add_adjacent_intervals (a := 0) (b := R/2) (c := R)
    (f := F) (μ := volume) (hc.intervalIntegrable ..) (hc.intervalIntegrable ..)
  have ht := intervalIntegral.integral_comp_sub_left (a := 0) (b := R/2) (f := F) R
  rw [sub_zero, show R-R/2=R/2 by ring] at ht
  rw [intervalIntegral.integral_of_le (show 0 ≤ R/2 by linarith),
    intervalIntegral.integral_of_le (show R/2 ≤ R by linarith),
    intervalIntegral.integral_of_le hR.le] at adj
  rw [intervalIntegral.integral_of_le (show 0 ≤ R/2 by linarith),
    intervalIntegral.integral_of_le (show R/2 ≤ R by linarith)] at ht
  rw [← adj, ← ht]
  congr 1
  apply integral_congr_ae (Filter.Eventually.of_forall fun x ↦ ?_)
  unfold F wing w
  rw [show 1-(R-x)/R = x/R by field_simp; ring]

/-- The entire positive wing obeys the multiplicity-dependent transition bound,
uniformly over the width and radius. The scale uses (1+R²)^(-s/2) exactly. -/
theorem positive_window_upper (k : ℕ) {s : ℝ} (hs : 1 < s) :
    ∃ C : ℝ, 0 < C ∧ ∀ {R d : ℝ}, 0 < R → 0 < d → 2 ≤ d*R →
    (∫ t : ℝ in Ioc 0 R, exp (2*d*t)*(1+t^2)^(-s/2)*(1-t/R)^(2*k)) ≤
      exp 2 * (∫ t : ℝ, (1+t^2)^(-s/2)) +
        C*(R*exp (2*d*R)*(1+R^2)^(-s/2)/(d*R)^(2*k+1)) := by
  obtain ⟨n,hn⟩ := exists_nat_gt (s+(2*k+1 : ℕ))
  let K : ℝ := 4^(s/2) * (2*k).factorial
  refine ⟨(n.factorial:ℝ)+K,by dsimp [K]; positivity,?_⟩
  intro R d hR hd hU
  let U := d*R
  have hpos : 0 < U := mul_pos hd hR
  have hone : 1 ≤ U := by dsimp [U]; linarith
  let B := R * exp (2*d*R) * w s R / U^(2*k+1)
  have hB : 0 ≤ B := by dsimp [B,U,w]; positivity
  have hw0 : 0 ≤ w s R := by unfold w; positivity
  have hpow : U^s * U^(2*k+1) ≤ (n.factorial:ℝ)*exp U := by
    calc
      _ = U^(s+((2*k+1:ℕ):ℝ)) := by rw [Real.rpow_add hpos,Real.rpow_natCast]
      _ ≤ U^(n:ℝ) := Real.rpow_le_rpow_of_exponent_le hone hn.le
      _ = U^n := Real.rpow_natCast ..
      _ ≤ _ := by
        have h := (div_le_iff₀ (by positivity : 0 < (n.factorial:ℝ))).mp (Real.pow_div_factorial_le_exp U hpos.le n)
        simpa [mul_comm] using h
  have hsmall : R*exp (d*R)*(d*R)^s*w s R ≤ n.factorial*B := by
    change R*exp U*U^s*w s R ≤ (n.factorial:ℝ)*(R*exp (2*d*R)*w s R / U^(2*k+1))
    rw [← mul_div_assoc,le_div_iff₀ (pow_pos hpos _)]
    calc
      _ = (R*exp U*w s R)*(U^s*U^(2*k+1)) := by ring
      _ ≤ (R*exp U*w s R)*((n.factorial:ℝ)*exp U) := mul_le_mul_of_nonneg_left hpow (by positivity)
      _ = _ := by rw [show 2*d*R = U+U by dsimp [U]; ring,Real.exp_add]; ring
  have hden : 1/(2*d)/R ≤ U⁻¹ := by
    change 1/(2*d)/R ≤ (d*R)⁻¹
    field_simp; nlinarith
  have hden' : (1/(2*d)/R)^(2*k) ≤ (U⁻¹)^(2*k) :=
    pow_le_pow_left₀ (by positivity) hden _
  have hlast : exp (2*d*R)*w s R*(1/(2*d)/R)^(2*k)/(2*d) ≤ B := by
    calc _ ≤ exp (2*d*R)*w s R*(U⁻¹)^(2*k)/d := by
                apply div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_left hden' (by positivity)) hd (by linarith)
         _ = _ := by dsimp [B,U]; rw [inv_pow,pow_succ]; field_simp
  have hter := (terminal_window_two_sided k (by linarith : 0 ≤ s) hR hd hU).2
  have hter' := hter.trans (mul_le_mul_of_nonneg_left hlast (by dsimp [K]; positivity : 0 ≤ K))
  have hfst := initial_window_le k hs hd hR hU
  change (∫ t in Ioc 0 R, wing k s d R t) ≤ _
  rw [split_wing k s d hR]
  change _ ≤ _ + ((n.factorial:ℝ)+K)*B
  rw [add_mul]
  apply (add_le_add hfst hter').trans
  change _ + K*B ≤ _
  dsimp only [w] at hsmall
  linarith

private theorem negative_window_estimates (k : ℕ) {c α s R : ℝ} (hc : 0 < c) (ha : c ≤ α)
    (hs : 0 ≤ s) (hR : 1 ≤ R) :
    IntegrableOn (fun y : ℝ ↦ exp (-(2*α)*y)*(1+y^2)^(-s/2)*(1+y/R)^(2*k)) (Ioi 0) ∧
    (∫ y : ℝ in Ioi 0, exp (-(2*α)*y)*(1+y^2)^(-s/2)*(1+y/R)^(2*k)) ≤
      ((2*k).factorial * exp c / c^(2*k)) / c := by
  let n := 2*k
  let C := (n.factorial:ℝ) * exp c / c^n
  have hC : 0 ≤ C := by dsimp [C]; positivity
  let F (y : ℝ) := exp (-(2*α)*y)*w s y*(1+y/R)^n
  have hcont : Continuous F := by
    dsimp only [F]; exact ((by fun_prop : Continuous (fun y : ℝ ↦ exp (-(2*α)*y))).mul (wc s)).mul (by fun_prop)
  have hbound (y : ℝ) (hy : y ∈ Ioi 0) : F y ≤ C*exp (-c*y) := by
    have hy0 : 0 ≤ y := (mem_Ioi.mp hy).le
    have hpoly : (1+y)^n ≤ (n.factorial:ℝ)*exp (c*(1+y))/c^n := by
      rw [le_div_iff₀ (pow_pos hc _), ← mul_pow]
      have h := (div_le_iff₀ (by positivity : 0 < (n.factorial:ℝ))).mp
        (Real.pow_div_factorial_le_exp (c*(1+y)) (by positivity) n)
      simpa [mul_comm] using h
    have hpow : (1+y/R)^n ≤ (1+y)^n :=
      pow_le_pow_left₀ (by positivity) (by linarith [div_le_self hy0 hR]) _
    have hw : w s y ≤ 1 := Real.rpow_le_one_of_one_le_of_nonpos (by nlinarith [sq_nonneg y]) (by linarith)
    have he : exp (-(2*α)*y) ≤ exp (-(2*c)*y) := Real.exp_le_exp.mpr
      (by nlinarith [mul_le_mul_of_nonneg_right ha hy0])
    dsimp only [F]
    calc _ ≤ (exp (-(2*c)*y) * 1) * ((n.factorial:ℝ)*exp (c*(1+y))/c^n) :=
            mul_le_mul (mul_le_mul he hw (by dsimp [w]; positivity) (exp_pos _).le)
              (hpow.trans hpoly) (by positivity) (by positivity)
         _ = _ := by
            have hh : exp (-(2*c)*y) * exp (c*(1+y)) = exp c * exp (-c*y) := by
              rw [← Real.exp_add,← Real.exp_add]; congr 1; ring
            calc
              _ = ((n.factorial:ℝ)/c^n)*(exp (-(2*c)*y)*exp (c*(1+y))) := by ring
              _ = _ := by rw [hh]; dsimp only [C]; ring
  have hi : IntegrableOn (fun y : ℝ ↦ C*exp (-c*y)) (Ioi 0) :=
    (integrableOn_exp_mul_Ioi (neg_lt_zero.mpr hc) 0).const_mul C
  have hFi : IntegrableOn F (Ioi 0) := by
    apply hi.mono' hcont.aestronglyMeasurable
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with y hy
    have hy0 : 0 ≤ y := (mem_Ioi.mp hy).le
    rw [Real.norm_of_nonneg (by dsimp [F,w]; positivity : 0 ≤ F y)]
    exact hbound y hy
  refine ⟨hFi,?_⟩
  apply (setIntegral_mono_on hFi hi measurableSet_Ioi hbound).trans_eq
  rw [integral_const_mul,integral_exp_mul_Ioi (neg_lt_zero.mpr hc) 0]
  dsimp [C,n]
  simp
  ring

/-- The reflected negative wing of the squared dual row is integrable. -/
theorem negative_window_integrable (k : ℕ) {c α s R : ℝ} (hc : 0 < c) (ha : c ≤ α)
    (hs : 0 ≤ s) (hR : 1 ≤ R) :
    IntegrableOn (fun y : ℝ ↦ exp (-(2*α)*y)*(1+y^2)^(-s/2)*(1+y/R)^(2*k)) (Ioi 0) :=
  (negative_window_estimates k hc ha hs hR).1

/-- The reflected negative wing is uniformly integrable when the decay rate
stays bounded below by c. The explicit constant is independent of the source radius. -/
theorem negative_window_upper (k : ℕ) {c α s R : ℝ} (hc : 0 < c) (ha : c ≤ α)
    (hs : 0 ≤ s) (hR : 1 ≤ R) :
    (∫ y : ℝ in Ioi 0, exp (-(2*α)*y)*(1+y^2)^(-s/2)*(1+y/R)^(2*k)) ≤
      ((2*k).factorial * exp c / c^(2*k)) / c :=
  (negative_window_estimates k hc ha hs hR).2

/-- The squared integral defining the dual norm of the truncated multiplicity
row satisfies the full uniform bound from the distance calculation. Here α is
the negative-wing margin p+ν and d is the positive-wing margin p−β. -/
theorem truncated_row_energy_upper (k : ℕ) {s c : ℝ} (hs : 1 < s) (hc : 0 < c) :
    ∃ C : ℝ, 0 < C ∧ ∀ {R d α : ℝ}, 1 ≤ R → 0 < d → c ≤ α → 2 ≤ d*R →
    (∫ t : ℝ in Iic 0, exp (2*α*t)*(1+t^2)^(-s/2)*(1-t/R)^(2*k)) +
    (∫ t : ℝ in Ioc 0 R, exp (2*d*t)*(1+t^2)^(-s/2)*(1-t/R)^(2*k)) ≤
      C*(1+exp (2*d*R)*R^(1-s)/(d*R)^(2*k+1)) := by
  obtain ⟨K,hK,hpos⟩ := positive_window_upper k hs
  let H := ((2*k).factorial * exp c / c^(2*k))/c +
    exp 2 * (∫ t : ℝ, (1+t^2)^(-s/2))
  refine ⟨max H K,lt_of_lt_of_le hK (le_max_right ..),?_⟩
  intro R d α hR hd ha hscale
  have hR0 : 0 < R := by linarith
  have hpos' := hpos hR0 hd hscale
  let F (t : ℝ) := exp (2*α*t)*(1+t^2)^(-s/2)*(1-t/R)^(2*k)
  have href : (∫ y in Ioi 0, F (-y)) = ∫ t in Iic 0, F t := by
    simpa only [neg_zero] using integral_comp_neg_Ioi 0 F
  have hneg := negative_window_upper k hc ha (by linarith : 0 ≤ s) hR
  have href' : (∫ t in Iic 0, F t) ≤ ((2*k).factorial * exp c / c^(2*k))/c := by
    rw [← href]
    simpa only [F,mul_neg,neg_mul,neg_sq,neg_div,sub_neg_eq_add] using hneg
  let B := exp (2*d*R)*R^(1-s)/(d*R)^(2*k+1)
  have hB : 0 ≤ B := by dsimp [B]; positivity
  have hw : (1+R^2)^(-s/2) ≤ R^(-s) := by
    have hh := Real.rpow_le_rpow_of_nonpos (sq_pos_of_pos hR0)
      (by linarith : R^2 ≤ 1+R^2) (by linarith : -s/2 ≤ 0)
    rwa [← Real.rpow_natCast_mul hR0.le,show ((2:ℕ):ℝ)*(-s/2) = -s by norm_num; ring] at hh
  have hh : R*exp (2*d*R)*(1+R^2)^(-s/2)/(d*R)^(2*k+1) ≤ B := by
    dsimp only [B]
    rw [show (1-s) = 1+(-s) by ring,Real.rpow_add hR0,Real.rpow_one,
      show exp (2*d*R)*(R*R^(-s)) = R*exp (2*d*R)*R^(-s) by ring]
    gcongr
  have hsum := add_le_add href' hpos'
  change _ ≤ max H K*(1+B)
  rw [mul_add,mul_one]
  apply hsum.trans
  calc
    _ ≤ H+K*B := by dsimp only [H]; linarith [mul_le_mul_of_nonneg_left hh hK.le]
    _ ≤ _ := add_le_add (le_max_left ..) (mul_le_mul_of_nonneg_right (le_max_right ..) hB)

end MasulloSourceResolution
