module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.FullWindow
public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.MellinMultiplicity

/-! The lower distance bound for a tilted unit-moment target and genuine native
finite-aperture theta trials. -/
@[expose] public noncomputable section
open MeasureTheory Real Set Function Filter NumberField IsDedekindDomain RiemannMasullo
open scoped Topology InnerProductSpace NNReal NumberField.AdeleRing
namespace MasulloSourceResolution
local notation "H" => Lp ℂ 2 (volume : Measure ℝ)
local notation "Cℚ" => IdeleClassGroup (𝓞 ℚ) ℚ
local notation "Iℚ" => IdeleGroup (𝓞 ℚ) ℚ

/-- Reciprocal square root of the physical weight after multiplication of
the probe by its Mellin exponential. -/
def tiltedDualFactor (s α d t : ℝ) : ℝ :=
  √(exp (2*(if t ≤ 0 then α else d)*t) * (1+t^2)^(-s/2))

private theorem factor_pos (s α d t : ℝ) : 0 < tiltedDualFactor s α d t := by
  unfold tiltedDualFactor; positivity

/-- Half-density coordinate of the tilted profile g(t) = exp(zt)u(t). -/
def tiltedColumn (s α d : ℝ) (g : ℝ → ℂ) (t : ℝ) : ℂ := g t / (tiltedDualFactor s α d t : ℂ)

/-- The tilted coordinate has exactly the physical squared norm density with
positive-wing exponent re(z)−d and negative-wing exponent α−re(z). -/
theorem tiltedColumn_sq_physical (s α d : ℝ) (z : ℂ) (u : ℝ → ℂ) (t : ℝ) :
    ‖tiltedColumn s α d (fun x ↦ u x * Complex.exp (z*x)) t‖^2 =
    ‖u t‖^2 * exp (2*(z.re-(if t ≤ 0 then α else d))*t) * (1+t^2)^(s/2) := by
  let a := if t ≤ 0 then α else d
  have hfac : ‖(tiltedDualFactor s α d t : ℂ)‖^2 = exp (2*a*t)*(1+t^2)^(-s/2) := by
    rw [Complex.norm_real,Real.norm_of_nonneg (factor_pos _ _ _ _).le,tiltedDualFactor,Real.sq_sqrt (by positivity)]
  have hw : (1+t^2)^(-s/2) = ((1+t^2)^(s/2))⁻¹ := by
    rw [show -s/2 = -(s/2) by ring,Real.rpow_neg (by positivity)]
  have he : exp (2*(z.re-a)*t) = exp (2*(z.re*t))/exp (2*a*t) := by
    rw [← Real.exp_sub]; congr 1; ring
  change _ = ‖u t‖^2 * exp (2*(z.re-a)*t) * _
  rw [tiltedColumn,norm_div,div_pow,norm_mul,mul_pow,Complex.norm_exp,Complex.mul_re,
    Complex.ofReal_re,Complex.ofReal_im,mul_zero,sub_zero,← Real.exp_nat_mul,hfac,hw,he]
  norm_num
  simp only [div_eq_mul_inv,mul_inv_rev,inv_inv]
  ring

private def rowWave (k : ℕ) (s α d R : ℝ) : ℝ → ℂ :=
  (Iic R).indicator fun t ↦ (((1-t/R)^k * tiltedDualFactor s α d t : ℝ) : ℂ)

private def wingSquare (k : ℕ) (s a R t : ℝ) :=
  exp (2*a*t) * (1+t^2)^(-s/2) * (1-t/R)^(2*k)

private theorem row_energy (k : ℕ) {s α d R : ℝ} (hs : 0 ≤ s) (ha : 0 < α) (hR : 1 ≤ R) :
    MemLp (rowWave k s α d R) 2 volume ∧
      (∫ t : ℝ, ‖rowWave k s α d R t‖^2) =
        (∫ t in Iic 0, wingSquare k s α R t) + ∫ t in Ioc 0 R, wingSquare k s d R t := by
  let f := wingSquare k s α R
  let g := wingSquare k s d R
  have hi : IntegrableOn f (Iic 0) := by
    apply (MeasurePreserving.integrableOn_comp_preimage (Measure.measurePreserving_neg volume)
      (Homeomorph.neg ℝ).measurableEmbedding).mp
    rw [show (fun x : ℝ ↦ -x) ⁻¹' Iic 0 = Ici 0 by ext x; simp]
    apply (integrableOn_Ici_iff_integrableOn_Ioi (by finiteness)).mpr
    simpa only [f,wingSquare,Function.comp_def,mul_neg,neg_mul,neg_sq,neg_div,sub_neg_eq_add] using
      negative_window_integrable k ha (le_refl α) hs hR
  have hc : Continuous (fun t : ℝ ↦ (1+t^2)^(-s/2)) :=
    (show Continuous (fun t : ℝ ↦ 1+t^2) by fun_prop).rpow_const
      (fun t ↦ Or.inl (show 1+t^2 ≠ 0 by positivity))
  have hgi : IntegrableOn g (Ioc 0 R) :=
    (show Continuous g by unfold g wingSquare; fun_prop).integrableOn_Icc.mono_set Ioc_subset_Icc_self
  have sq (t : ℝ) : ‖rowWave k s α d R t‖^2 =
      (Iic 0).indicator f t + (Ioc 0 R).indicator g t := by
    have h (a : ℝ) :
        ‖(((1-t/R)^k * √(exp (2*a*t)*(1+t^2)^(-s/2)) : ℝ) : ℂ)‖^2 =
        wingSquare k s a R t := by
      rw [Complex.norm_real,Real.norm_eq_abs,sq_abs,mul_pow,Real.sq_sqrt (by positivity),← pow_mul]
      unfold wingSquare
      rw [Nat.mul_comm k 2, mul_comm]
    by_cases ht : t ≤ 0
    · have htR : t ≤ R := by linarith
      simpa [rowWave,tiltedDualFactor,f,g,ht,htR,not_lt.mpr ht] using h α
    · by_cases htR : t ≤ R
      · simpa [rowWave,tiltedDualFactor,f,g,ht,htR,lt_of_not_ge ht] using h d
      · simp [rowWave,ht,htR]
  have hm : AEStronglyMeasurable (rowWave k s α d R) volume := by
    apply Measurable.aestronglyMeasurable
    apply Measurable.indicator _ measurableSet_Iic
    unfold tiltedDualFactor
    have ht : Measurable (fun t : ℝ ↦ if t ≤ 0 then α else d) :=
      Measurable.ite measurableSet_Iic measurable_const measurable_const
    fun_prop
  have hAB := (hi.integrable_indicator measurableSet_Iic).add (hgi.integrable_indicator measurableSet_Ioc)
  refine ⟨(memLp_two_iff_integrable_sq_norm hm).mpr (hAB.congr (ae_of_all _ fun t ↦ (sq t).symm)),?_⟩
  simp_rw [sq]
  rw [integral_add (hi.integrable_indicator measurableSet_Iic) (hgi.integrable_indicator measurableSet_Ioc),
    integral_indicator measurableSet_Iic, integral_indicator measurableSet_Ioc]

private def boundedRow (k : ℕ) {s α : ℝ} (d : ℝ) {R : ℝ} (hs : 0 ≤ s) (ha : 0 < α) (hR : 1 ≤ R) :
    H →L[ℂ] ℂ := innerSL ℂ ((row_energy k (d := d) hs ha hR).1.toLp (rowWave k s α d R))

private theorem boundedRow_sq (k : ℕ) {s α : ℝ} (d : ℝ) {R : ℝ} (hs : 0 ≤ s) (ha : 0 < α) (hR : 1 ≤ R) :
    ‖boundedRow k d hs ha hR‖^2 =
      (∫ t in Iic 0, wingSquare k s α R t) + ∫ t in Ioc 0 R, wingSquare k s d R t := by
  let v := (row_energy k (d := d) hs ha hR).1.toLp (rowWave k s α d R)
  rw [← (row_energy k (d := d) hs ha hR).2, boundedRow, innerSL_apply_norm,
    ← inner_self_eq_norm_sq (𝕜 := ℂ),L2.inner_def,← integral_re (L2.integrable_inner v v)]
  apply integral_congr_ae
  filter_upwards [(row_energy k (d := d) hs ha hR).1.coeFn_toLp] with t ht
  rw [ht]; exact inner_self_eq_norm_sq (𝕜 := ℂ) _

private theorem boundedRow_apply (k : ℕ) {s α d R : ℝ} (hs : 0 ≤ s) (ha : 0 < α) (hR : 1 ≤ R)
    (x : H) (g : ℝ → ℂ) (hx : (x : ℝ → ℂ) =ᵐ[volume] tiltedColumn s α d g) :
    boundedRow k d hs ha hR x = truncatedRow k R g := by
  rw [boundedRow,innerSL_apply_apply,L2.inner_def,truncatedRow,← integral_indicator measurableSet_Iic]
  apply integral_congr_ae
  filter_upwards [(row_energy k (d := d) hs ha hR).1.coeFn_toLp,hx] with t ht hxt
  rw [ht,hxt,RCLike.inner_apply]
  by_cases h : t ≤ R
  · have hp := Complex.ofReal_ne_zero.mpr (factor_pos s α d t).ne'
    simp only [rowWave,mem_Iic.mpr h,indicator_of_mem,tiltedColumn, Complex.conj_ofReal]
    push_cast
    field_simp
  · simp [rowWave,h]

/-- Native theta profiles supported at or below R, tilted at z and embedded
in the moving Hilbert space. All these trials have the same support aperture. -/
def supportedThetaTrials (χ : PontryaginDual Cℚ) (τ : ℝ≥0ˣ →ₜ* Iℚ) (z : ℂ)
    (s α d R : ℝ) : Set H := {x | ∃ f : adelePolarSubspace ℚ,
      (∀ t, R < t → centeredLogThetaLift χ τ f t = 0) ∧
      (x : ℝ → ℂ) =ᵐ[volume] tiltedColumn s α d
        (fun t ↦ centeredLogThetaLift χ τ f t * Complex.exp (z*t))}

/-- The full lower distance bound for every unit-moment tilted target with fixed
upper support and finite moments through k. It holds for the closed span of all
native polar-free theta profiles supported below the varying upper aperture.
The exponential width and lower-wing margin vary independently. -/
theorem native_finite_source_distance_lower (χ : PontryaginDual Cℚ) (τ : ℝ≥0ˣ →ₜ* Iℚ)
    (hτ : RightInverse τ (ideleNorm ℚ)) (z : ℂ) (k : ℕ)
    (hord : ((k+1 : ℕ) : WithTop ℤ) ≤ meromorphicOrderAt (continuedCompletedHeckeL χ) (z+1/2))
    {s c r : ℝ} (hs : 1 < s) (hc : 0 < c) (g : ℝ → ℂ)
    (hsupp : ∀ t, r < t → g t = 0)
    (hint : ∀ j ≤ k, Integrable (fun t : ℝ ↦ (t:ℂ)^j*g t)) (hn : (∫ t, g t) = 1) :
    ∃ C R₀ : ℝ, 0 < C ∧ 1 ≤ R₀ ∧ ∀ {R d α : ℝ}, R₀ ≤ R → 0 < d → c ≤ α → 2 ≤ d*R →
      ∀ x : H, (x : ℝ → ℂ) =ᵐ[volume] tiltedColumn s α d g →
      let G := (Submodule.span ℂ (supportedThetaTrials χ τ z s α d R)).topologicalClosure
      1/(C*(1+exp (2*d*R)*R^(1-s)/(d*R)^(2*k+1))) ≤ ‖x-G.starProjection x‖^2 := by
  have hlim : Tendsto (fun R ↦ ‖truncatedRow k R g‖) atTop (𝓝 1) := by
    simpa [hn] using (truncatedRow_tendsto k g hsupp hint).norm
  obtain ⟨R₀,hval⟩ := eventually_atTop.mp (hlim.eventually_const_lt (by norm_num : (1/2:ℝ)<1))
  obtain ⟨K,hK,henergy⟩ := truncated_row_energy_upper k hs hc
  refine ⟨4*K,max R₀ 1,by positivity,le_max_right ..,?_⟩
  intro R d α hR hd ha hscale x hx G
  have hR1 := (le_max_right R₀ 1).trans hR
  have hR0 : 0 < R := by linarith
  have ha0 := hc.trans_le ha
  have hs0 : 0 ≤ s := by linarith
  let row := boundedRow k d hs0 ha0 hR1
  have hgen (y : H) (hy : y ∈ supportedThetaTrials χ τ z s α d R) : row y = 0 := by
    obtain ⟨f,hf,hrep⟩ := hy
    exact (boundedRow_apply k hs0 ha0 hR1 y _ hrep).trans
      (native_theta_truncatedRow_zero χ τ hτ f z k hord R hf)
  have hG : G ≤ row.ker := (Submodule.span ℂ _).topologicalClosure_minimal
    (Submodule.span_le.mpr hgen) row.isClosed_ker
  have hz : row (G.starProjection x) = 0 := hG (G.starProjection_apply_mem x)
  let B := exp (2*d*R)*R^(1-s)/(d*R)^(2*k+1)
  have hB : 0 ≤ B := by dsimp [B]; positivity
  have he : ‖row‖^2 ≤ K*(1+B) := (boundedRow_sq k d hs0 ha0 hR1).trans_le
    (henergy hR1 hd ha hscale)
  have hsmall := (hval R ((le_max_left ..).trans hR)).le
  have hop := row.le_opNorm (x-G.starProjection x)
  rw [map_sub,hz,sub_zero,show row x = _ from boundedRow_apply k hs0 ha0 hR1 x g hx] at hop
  have hsq := mul_self_le_mul_self (by norm_num : (0:ℝ) ≤ 1/2) (hsmall.trans hop)
  have hsq' := mul_le_mul_of_nonneg_right he (sq_nonneg ‖x-G.starProjection x‖)
  change 1/(4*K*(1+B)) ≤ _
  apply (div_le_iff₀ (by positivity)).mpr
  nlinarith

end MasulloSourceResolution
