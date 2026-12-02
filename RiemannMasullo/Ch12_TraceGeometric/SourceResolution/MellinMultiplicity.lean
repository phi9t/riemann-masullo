module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.ThetaEnergy
public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.TruncatedRow
public import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas

/-! All lower Mellin moments of a native global theta source at a multiple zero. -/
@[expose] public noncomputable section
open NumberField IsDedekindDomain MeasureTheory Set Function Real RiemannMasullo
open scoped Topology NNReal NumberField.AdeleRing
namespace MasulloSourceResolution

local notation "Cℚ" => IdeleClassGroup (𝓞 ℚ) ℚ
local notation "Iℚ" => IdeleGroup (𝓞 ℚ) ℚ

private theorem native_weight_rep {u : ℝ → ℂ} (hc : Continuous u) {b : ℝ} (hb : 0 ≤ b)
    (hi : MemLp (cubicColumn b u) 2 volume) :
    ∃ f : CompactIntervalSobolev volume id (-b) b 3, (f : ℝ → ℂ) =ᵐ[volume] u := by
  let ρ := intervalSobolevDensity (-b) b 3
  have hd : Continuous ρ := by
    change Continuous (fun t : ℝ ↦ max (exp (2*(-b)*t)) (exp (2*b*t)) * (1+t^2)^((3:ℝ)/2))
    fun_prop (disch := intros; positivity)
  have hp (t : ℝ) : 0 < ρ t :=
    mul_pos (lt_of_lt_of_le (exp_pos _) (le_max_left ..)) (Real.rpow_pos_of_pos (by positivity) _)
  let μ := (volume : Measure ℝ).withDensity fun t ↦ ENNReal.ofReal (ρ t)
  have hac : volume ≪ μ := withDensity_absolutelyContinuous' hd.measurable.ennreal_ofReal.aemeasurable
    (ae_of_all _ fun t ↦ (ENNReal.ofReal_pos.mpr (hp t)).ne')
  have hsq := (memLp_two_iff_integrable_sq_norm hi.aestronglyMeasurable).mp hi
  have hmem : MemLp u 2 μ := by
    apply (memLp_two_iff_integrable_sq_norm hc.aestronglyMeasurable).mpr
    apply (integrable_withDensity_iff hd.measurable.ennreal_ofReal (ae_of_all _ fun _ ↦ ENNReal.ofReal_lt_top)).2
    refine hsq.congr (ae_of_all _ fun t ↦ ?_)
    change ‖cubicColumn b u t‖^2 = ‖u t‖^2*(ENNReal.ofReal (ρ t)).toReal
    rw [ENNReal.toReal_ofReal (hp t).le,cubicColumn_sq_native_weight hb,mul_comm]
  exact ⟨hmem.toLp u,hac.ae_eq hmem.coeFn_toLp⟩

/-- At a native completed zero of order at least m, all m full tilted moments of
every genuine polar-free theta source exist and vanish. -/
theorem native_theta_moment_vanishing (χ : PontryaginDual Cℚ) (τ : ℝ≥0ˣ →ₜ* Iℚ)
    (hτ : RightInverse τ (ideleNorm ℚ)) (f : adelePolarSubspace ℚ) {z : ℂ} {m k : ℕ}
    (hord : (m : WithTop ℤ) ≤ meromorphicOrderAt (continuedCompletedHeckeL χ) (z+1/2))
    (hk : k < m) :
    let u := centeredLogThetaLift χ τ f
    Integrable (fun t : ℝ ↦ (t:ℂ)^k * (u t * Complex.exp (z*t))) ∧
      (∫ t : ℝ, (t:ℂ)^k * (u t * Complex.exp (z*t))) = 0 := by
  intro u
  let Z (w : ℂ) := globalThetaMellinIntegral f.val (ideleClassNormTwist χ w)
  obtain ⟨hf,hF⟩ := (mem_adelePolarSubspace _).mp f.property
  have ha : AnalyticAt ℂ Z (z+1/2) :=
    (globalThetaMellinIntegral_entire_of_vanishing f.val hf hF χ).analyticAt _
  have ho : (m : WithTop ℤ) ≤ meromorphicOrderAt Z (z+1/2) :=
    hord.trans ((le_max_right ..).trans ((isLeast_globalThetaMellinIntegral_orders χ (z+1/2)).2 ⟨f,rfl⟩))
  have horder : (m : ℕ∞) ≤ analyticOrderAt Z (z+1/2) := by
    rw [ha.meromorphicOrderAt_eq] at ho
    cases h : analyticOrderAt Z (z+1/2) with
    | top => simp
    | coe j =>
      change (m : WithTop ℤ) ≤ (analyticOrderAt Z (z+1/2)).map (fun n : ℕ ↦ (n:ℤ)) at ho
      rw [h] at ho
      simpa using ho
  have hzero := (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero ha).mp horder k hk
  let b := |z.re|+1
  have hb : 0 ≤ b := by dsimp [b]; positivity
  have hz : z.re ∈ Ioo (-b) b := by
    dsimp [b]; exact ⟨by linarith [neg_abs_le z.re],by linarith [le_abs_self z.re]⟩
  obtain ⟨v,hv⟩ := native_weight_rep (theta_profile_rapid χ τ hτ f).1 hb (cubic_native_theta_memLp χ τ hτ f b)
  obtain ⟨_,hint,hd⟩ := scalarIntervalSobolev_iteratedDeriv_mellin (-b) b 3 (by norm_num) v k z hz
  have hfun : (fun w : ℂ ↦ ∫ t : ℝ, v t * Complex.exp (w*t)) = fun w ↦ Z (w+1/2) := by
    funext w
    apply Eq.trans _ (centeredLogThetaLift_integral_eq_global χ τ hτ f w)
    apply integral_congr_ae
    filter_upwards [hv] with t ht
    rw [ht]
  rw [hfun,iteratedDeriv_comp_add_const] at hd
  change iteratedDeriv k Z (z+1/2) = _ at hd
  rw [hzero] at hd
  have hrep : (fun t : ℝ ↦ v t * (t:ℂ)^k * Complex.exp (z*t)) =ᵐ[volume]
      fun t : ℝ ↦ (t:ℂ)^k * (u t * Complex.exp (z*t)) := by
    filter_upwards [hv] with t ht
    change v t * _ * _ = _ * (centeredLogThetaLift χ τ f t * _)
    rw [ht]; ring
  exact ⟨hint.congr hrep,(integral_congr_ae hrep).symm.trans hd.symm⟩

/-- The finite-aperture polynomial row annihilates each actual native theta
profile with the specified upper support and with sufficient zero multiplicity. -/
theorem native_theta_truncatedRow_zero (χ : PontryaginDual Cℚ) (τ : ℝ≥0ˣ →ₜ* Iℚ)
    (hτ : RightInverse τ (ideleNorm ℚ)) (f : adelePolarSubspace ℚ) (z : ℂ) (k : ℕ)
    (hord : ((k+1 : ℕ) : WithTop ℤ) ≤ meromorphicOrderAt (continuedCompletedHeckeL χ) (z+1/2))
    (R : ℝ) (hs : ∀ t, R < t → centeredLogThetaLift χ τ f t = 0) :
    truncatedRow k R (fun t ↦ centeredLogThetaLift χ τ f t * Complex.exp (z*t)) = 0 := by
  apply truncatedRow_eq_zero
  · intro t ht; rw [hs t ht,zero_mul]
  · intro j hj; exact (native_theta_moment_vanishing χ τ hτ f hord (Nat.lt_succ_of_le hj)).1
  · intro j hj; exact (native_theta_moment_vanishing χ τ hτ f hord (Nat.lt_succ_of_le hj)).2

end MasulloSourceResolution
