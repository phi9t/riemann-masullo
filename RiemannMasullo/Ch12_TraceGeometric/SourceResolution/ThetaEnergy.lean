module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.NativeThetaProjection

/-! Every native polar-free theta source gives a weighted L² representative in the
radial chart. The family of global columns can equivalently be taken as an image. -/
@[expose] public noncomputable section
open NumberField IsDedekindDomain MeasureTheory Set Filter Real Function RiemannMasullo
open scoped Topology NNReal NumberField.AdeleRing

namespace MasulloSourceResolution
local notation "Cℚ" => IdeleClassGroup (𝓞 ℚ) ℚ
local notation "Iℚ" => IdeleGroup (𝓞 ℚ) ℚ

/-- Native centered profiles are continuous and decay at both ends at every exponential rate. -/
theorem theta_profile_rapid (χ : PontryaginDual Cℚ) (τ : ℝ≥0ˣ →ₜ* Iℚ)
    (hτ : RightInverse τ (ideleNorm ℚ)) (f : adelePolarSubspace ℚ) :
    Continuous (centeredLogThetaLift χ τ f) ∧ ∀ N : ℕ, ∃ C T : ℝ, 0 < C ∧ 0 < T ∧
      ∀ t : ℝ, T < |t| → ‖centeredLogThetaLift χ τ f t‖ ≤ C * exp (-(N:ℝ)*|t|) := by
  let ω := χ.comp (⟨(ideleClassNorm ℚ).ker.subtype, continuous_subtype_val⟩ :
    (ideleClassNorm ℚ).ker →ₜ* Cℚ)
  let e := Real.expOrderIso.toHomeomorph.trans (Nonneg.unitsHomeomorphPos ℝ).symm
  let g (t : ℝ) : Cℚ := QuotientGroup.mk (τ (e t))
  have hg : Continuous g := continuous_quotient_mk'.comp (τ.continuous.comp e.continuous)
  change Continuous (fun t ↦ homogeneousAdelicTheta ω f.val (g t) * (χ (g t) : ℂ) *
    Complex.exp ((t:ℂ)/2)) ∧ _
  refine ⟨(((homogeneousAdelicTheta_continuous ω f.val).comp hg).mul
    (continuous_subtype_val.comp (χ.continuous.comp hg))).mul (by fun_prop),?_⟩
  intro N
  obtain ⟨C,T,hC,hT,h⟩ := homogeneousAdelicTheta_decay_both ω f.val (Or.inl f.property) (N+1)
  refine ⟨C,T,hC,hT,?_⟩
  intro t ht
  have he : log (((ideleClassNorm ℚ (g t)).val : ℝ)) = t := by
    rw [show ideleClassNorm ℚ (g t) = e t from hτ (e t)]; exact Real.log_exp t
  have hh := h (g t) (by change T < |log (((ideleClassNorm ℚ (g t)).val : ℝ))|; rwa [he])
  change ‖homogeneousAdelicTheta ω f.val (g t)‖ ≤ C*exp (-((N+1:ℕ):ℝ)*|log (((ideleClassNorm ℚ (g t)).val : ℝ))|) at hh
  rw [he] at hh
  change ‖homogeneousAdelicTheta ω f.val (g t) * (χ (g t) : ℂ) * Complex.exp ((t:ℂ)/2)‖ ≤ _
  rw [norm_mul,norm_mul,Circle.norm_coe,mul_one,Complex.norm_exp]
  calc
    _ ≤ (C*exp (-((N+1:ℕ):ℝ)*|t|)) * exp (((t:ℂ)/2).re) := mul_le_mul_of_nonneg_right hh (exp_pos _).le
    _ ≤ C*exp (-(N:ℝ)*|t|) := by
      rw [mul_assoc, ← Real.exp_add]
      apply mul_le_mul_of_nonneg_left _ hC.le
      apply Real.exp_le_exp.mpr
      simp only [Nat.cast_add,Nat.cast_one,Complex.div_ofNat_re,Complex.ofReal_re]
      nlinarith [le_abs_self t, abs_nonneg t]

/-- All global generators, at every nonnegative symmetric width, belong to the
order-three Hilbert space via the physical half density. -/
theorem cubic_native_theta_memLp (χ : PontryaginDual Cℚ) (τ : ℝ≥0ˣ →ₜ* Iℚ)
    (hτ : RightInverse τ (ideleNorm ℚ)) (f : adelePolarSubspace ℚ) (b : ℝ) :
    MemLp (cubicColumn b (centeredLogThetaLift χ τ f)) 2 volume := by
  let u := centeredLogThetaLift χ τ f
  obtain ⟨hc,hdec⟩ := theta_profile_rapid χ τ hτ f
  have hcu : Continuous u := hc
  have hw : Continuous (fun t : ℝ ↦ (1+t^2)^((3:ℝ)/4)) :=
    (show Continuous (fun t : ℝ ↦ 1+t^2) by fun_prop).rpow_const
      (fun t ↦ Or.inl (show 1+t^2 ≠ 0 by positivity))
  have hcol : Continuous (cubicColumn b u) := by unfold cubicColumn; fun_prop
  obtain ⟨N,hN⟩ := exists_nat_gt (b+3)
  obtain ⟨C,T,hC,hT,hh⟩ := hdec N
  have hbound (t : ℝ) (ht : T < |t|) : ‖cubicColumn b u t‖^2 ≤ C^2 * exp (-|t|) := by
    have hbase : 1+t^2 ≤ exp (2*|t|) := by
      calc _ ≤ (1+|t|)^2 := by nlinarith [sq_abs t, abs_nonneg t]
           _ ≤ (exp |t|)^2 := pow_le_pow_left₀ (by positivity) (by linarith [Real.add_one_le_exp |t|]) _
           _ = _ := by rw [← Real.exp_nat_mul]; norm_num
    have hp := Real.rpow_le_rpow (by positivity : 0 ≤ 1+t^2) hbase (by norm_num : 0 ≤ (3:ℝ)/4)
    rw [← Real.exp_mul] at hp
    have hb' : ‖cubicColumn b u t‖ ≤ C * exp (-|t|/2) := by
      rw [cubicColumn,norm_mul,Complex.norm_real,Real.norm_of_nonneg (by positivity)]
      calc
        _ ≤ exp (b*|t|) * exp ((2*|t|)*(3/4)) * (C * exp (-(N:ℝ)*|t|)) := by gcongr; exact hh t ht
        _ = C * exp ((b+3/2-N)*|t|) := by
          rw [show exp (b*|t|) * exp ((2*|t|)*(3/4)) * (C * exp (-(N:ℝ)*|t|)) =
            C * ((exp (b*|t|) * exp ((2*|t|)*(3/4))) * exp (-(N:ℝ)*|t|)) by ring,
            ← Real.exp_add, ← Real.exp_add]; congr 2; ring
        _ ≤ _ := by
          gcongr
          nlinarith [mul_nonneg (show 0 ≤ (N:ℝ)-b-2 by linarith) (abs_nonneg t)]
    apply (pow_le_pow_left₀ (norm_nonneg _) hb' 2).trans_eq
    rw [mul_pow, ← Real.exp_nat_mul]; norm_num; ring_nf; simp
  apply (memLp_two_iff_integrable_sq_norm hcol.aestronglyMeasurable).mpr
  apply (hcol.norm.pow 2).locallyIntegrable.integrable_of_isBigO_atBot_atTop
    (g := Real.exp) (g' := fun t : ℝ ↦ exp (-t))
  · apply Asymptotics.isBigO_iff.mpr
    refine ⟨C^2,?_⟩
    filter_upwards [eventually_lt_atBot (-T)] with t ht
    have h := hbound t (by rw [abs_of_neg (by linarith : t < 0)]; linarith)
    simpa [Real.norm_of_nonneg,abs_of_neg (by linarith : t<0)] using h
  · refine ⟨Iic 0,Iic_mem_atBot _,?_⟩
    simpa using integrableOn_exp_mul_Iic (show (0:ℝ) < 1 by norm_num) (0:ℝ)
  · apply Asymptotics.isBigO_iff.mpr
    refine ⟨C^2,?_⟩
    filter_upwards [eventually_gt_atTop T] with t ht
    have h := hbound t (by rwa [abs_of_pos (hT.trans ht)])
    simpa [Real.norm_of_nonneg,abs_of_pos (hT.trans ht)] using h
  · exact ⟨Ioi 0,Ioi_mem_atTop _,integrableOn_exp_neg_Ioi 0⟩

/-- The global generator set is exactly the image of the specified source family. -/
theorem thetaSources_eq_image (χ : PontryaginDual Cℚ) (τ : ℝ≥0ˣ →ₜ* Iℚ)
    (hτ : RightInverse τ (ideleNorm ℚ)) (b : ℝ) (A : Set (adelePolarSubspace ℚ)) :
    thetaSources χ τ b A = (fun f ↦ (cubic_native_theta_memLp χ τ hτ f b).toLp
      (cubicColumn b (centeredLogThetaLift χ τ f))) '' A := by
  ext y
  constructor
  · rintro ⟨f,hf,hy⟩
    refine ⟨f,hf,?_⟩
    apply Lp.ext
    exact (cubic_native_theta_memLp χ τ hτ f b).coeFn_toLp.trans hy.symm
  · rintro ⟨f,hf,rfl⟩
    exact ⟨f,hf,(cubic_native_theta_memLp χ τ hτ f b).coeFn_toLp⟩

end MasulloSourceResolution
