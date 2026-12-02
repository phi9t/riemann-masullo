module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.ProjectionEstimate
public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.Analysis.InnerProductSpace.LinearMap

/-! The critical-line Mellin functional in half-density coordinates at order three. -/

@[expose] public noncomputable section

open MeasureTheory Filter Real
open scoped Topology InnerProductSpace

namespace MasulloSourceResolution

private theorem mass_integrable :
    Integrable (fun t : ℝ ↦ (1 + t ^ 2) ^ (-(3:ℝ)/2)) := by
  simpa [Real.norm_eq_abs, sq_abs] using
    (integrable_rpow_neg_one_add_norm_sq (E := ℝ) (μ := volume) (r := 3) (by simp))

/-- Exact mass of the reciprocal cubic Sobolev density on the real log line. -/
theorem reciprocal_cubic_mass :
    (∫ t : ℝ, (1 + t ^ 2) ^ (-(3:ℝ)/2)) = 2 := by
  have hder (t : ℝ) :
      HasDerivAt (fun u ↦ sin (arctan u)) ((1 + t ^ 2) ^ (-(3:ℝ)/2)) t := by
    convert (hasDerivAt_arctan' t).sin using 1
    rw [cos_arctan, one_div, Real.sqrt_eq_rpow, ← Real.rpow_neg (by positivity)]
    rw [← Real.rpow_neg_one, ← Real.rpow_add (by positivity)]
    norm_num
  have hb := Real.continuous_sin.continuousAt.tendsto.comp
    (tendsto_nhds_of_tendsto_nhdsWithin Real.tendsto_arctan_atBot)
  have ht := Real.continuous_sin.continuousAt.tendsto.comp
    (tendsto_nhds_of_tendsto_nhdsWithin Real.tendsto_arctan_atTop)
  simpa [Function.comp_def, Real.sin_neg, Real.sin_pi_div_two, one_add_one_eq_two] using
    integral_of_hasDerivAt_of_tendsto hder mass_integrable hb ht

/-- In ordinary L² coordinates the Riesz vector carries the reciprocal square root of
the Sobolev density. Multiplying a physical column by the square root of the density
therefore recovers its unweighted Mellin moment. -/
def cubicWave (γ b t : ℝ) : ℂ :=
  Complex.exp (((-γ*t : ℝ) : ℂ) * Complex.I) *
    ((Real.exp (-b*|t|) * (1+t^2) ^ (-(3:ℝ)/4) : ℝ) : ℂ)

private theorem wave_norm_sq (γ b t : ℝ) :
    ‖cubicWave γ b t‖ ^ 2 = Real.exp (-b*|t|) ^ 2 * (1+t^2) ^ (-(3:ℝ)/2) := by
  rw [cubicWave, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul, Complex.norm_real, Real.norm_eq_abs,
    sq_abs, mul_pow, ← Real.rpow_mul_natCast (by positivity)]
  norm_num

private theorem wave_norm_sq_le (γ : ℝ) {b : ℝ} (hb : 0 ≤ b) (t : ℝ) :
    ‖cubicWave γ b t‖ ^ 2 ≤ (1+t^2) ^ (-(3:ℝ)/2) := by
  rw [wave_norm_sq]
  apply mul_le_of_le_one_left (by positivity)
  have h : Real.exp (-b*|t|) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [abs_nonneg t])
  exact pow_le_one₀ (Real.exp_pos _).le h

/-- The weighted Mellin wave belongs to ordinary L² at nonnegative width. -/
theorem wave_memLp (γ : ℝ) {b : ℝ} (hb : 0 ≤ b) :
    MemLp (cubicWave γ b) 2 volume := by
  have hc : Continuous (cubicWave γ b) := by
    unfold cubicWave
    have hw : Continuous (fun t : ℝ ↦ (1+t^2)^(-(3:ℝ)/4)) :=
      (show Continuous (fun t : ℝ ↦ 1+t^2) by fun_prop).rpow_const
        (fun t ↦ Or.inl (show 1+t^2 ≠ 0 by positivity))
    fun_prop
  apply (memLp_two_iff_integrable_sq_norm hc.aestronglyMeasurable).mpr
  apply mass_integrable.mono' (hc.norm.pow 2).aestronglyMeasurable
  exact Filter.Eventually.of_forall fun t ↦ by
    change ‖‖cubicWave γ b t‖ ^ 2‖ ≤ _
    rw [Real.norm_of_nonneg (sq_nonneg _)]
    exact wave_norm_sq_le γ hb t

/-- Continuous Mellin row on the normalized radial L² chart for each nonnegative width. -/
def cubicMellinRow (γ : ℝ) {b : ℝ} (hb : 0 ≤ b) : Lp ℂ 2 (volume : Measure ℝ) →L[ℂ] ℂ :=
  innerSL ℂ ((wave_memLp γ hb).toLp (cubicWave γ b))

private theorem row_norm_integral (γ : ℝ) {b : ℝ} (hb : 0 ≤ b) :
    ‖cubicMellinRow γ hb‖ ^ 2 = ∫ t : ℝ, ‖cubicWave γ b t‖ ^ 2 := by
  let v := (wave_memLp γ hb).toLp (cubicWave γ b)
  rw [cubicMellinRow, innerSL_apply_norm, ← inner_self_eq_norm_sq (𝕜 := ℂ),
    L2.inner_def, ← integral_re (L2.integrable_inner v v)]
  apply integral_congr_ae
  filter_upwards [(wave_memLp γ hb).coeFn_toLp] with t ht
  rw [ht]
  exact inner_self_eq_norm_sq (𝕜 := ℂ) _

/-- The squared dual norm is at most two at every nonnegative symmetric half-width. -/
theorem cubicMellinRow_norm_sq_le (γ : ℝ) {b : ℝ} (hb : 0 ≤ b) :
    ‖cubicMellinRow γ hb‖ ^ 2 ≤ 2 := by
  rw [row_norm_integral, ← reciprocal_cubic_mass]
  apply integral_mono _ mass_integrable (wave_norm_sq_le γ hb)
  exact (memLp_two_iff_integrable_sq_norm (wave_memLp γ hb).aestronglyMeasurable).mp
    (wave_memLp γ hb)

/-- At zero exponential half-width the constant two is attained. -/
theorem cubicMellinRow_norm_sq_zero (γ : ℝ) : ‖cubicMellinRow γ (le_refl 0)‖ ^ 2 = 2 := by
  simpa [row_norm_integral, wave_norm_sq] using reciprocal_cubic_mass

/-- Half-density coordinate of the physical column u in the order-three space. -/
def cubicColumn (b : ℝ) (u : ℝ → ℂ) (t : ℝ) : ℂ :=
  ((Real.exp (b*|t|) * (1+t^2) ^ ((3:ℝ)/4) : ℝ) : ℂ) * u t

/-- The functional on the half-density representative is the ordinary unweighted
critical-line Mellin integral, with the positive-exponent convention. -/
theorem cubicMellinRow_apply_column (γ : ℝ) {b : ℝ} (hb : 0 ≤ b)
    (x : Lp ℂ 2 (volume : Measure ℝ)) (u : ℝ → ℂ)
    (hx : (x : ℝ → ℂ) =ᵐ[volume] cubicColumn b u) :
    cubicMellinRow γ hb x = ∫ t : ℝ, u t * Complex.exp ((γ : ℂ) * Complex.I * t) := by
  rw [cubicMellinRow, innerSL_apply_apply, L2.inner_def]
  apply integral_congr_ae
  filter_upwards [(wave_memLp γ hb).coeFn_toLp, hx] with t ht hx'
  rw [ht, hx']
  have hc : (Real.exp (-b*|t|) * (1+t^2) ^ (-(3:ℝ)/4)) *
      (Real.exp (b*|t|) * (1+t^2) ^ ((3:ℝ)/4)) = 1 := by
    rw [mul_mul_mul_comm, ← Real.exp_add, ← Real.rpow_add (by positivity)]
    ring_nf
    simp
  have hp : starRingEnd ℂ (Complex.exp (((-γ*t : ℝ):ℂ) * Complex.I)) =
      Complex.exp ((γ:ℂ) * Complex.I * t) := by
    rw [← Complex.exp_conj, map_mul, Complex.conj_ofReal, Complex.conj_I]
    congr 1
    push_cast
    ring
  simp only [cubicColumn, cubicWave, RCLike.inner_apply, map_mul, hp, Complex.conj_ofReal]
  have hcc := congrArg Complex.ofReal hc
  push_cast at hcc ⊢
  linear_combination (u t * Complex.exp ((γ:ℂ)*Complex.I*t)) * hcc

/-- The sharp row normalization gives the half-unit bound on closed spans. It suffices
to verify the unnormalized generator moments before taking either closed span. -/
theorem cubic_closed_span_half (γ : ℝ) {b : ℝ} (hb : 0 ≤ b)
    (localCols globalCols : Set (Lp ℂ 2 (volume : Measure ℝ)))
    (x : Lp ℂ 2 (volume : Measure ℝ)) (hx : x ∈ localCols)
    (hx1 : cubicMellinRow γ hb x = 1) (hg : ∀ y ∈ globalCols, cubicMellinRow γ hb y = 0) :
    let L := (Submodule.span ℂ localCols).topologicalClosure
    let G := (Submodule.span ℂ globalCols).topologicalClosure
    (1/2:ℝ) ≤ (⟪x,(L.starProjection - G.starProjection) x⟫_ℂ).re := by
  intro L G
  have hL : x ∈ L := (Submodule.span ℂ localCols).le_topologicalClosure (Submodule.subset_span hx)
  have hG : G ≤ (cubicMellinRow γ hb).ker := (Submodule.span ℂ globalCols).topologicalClosure_minimal
    (Submodule.span_le.mpr hg) (cubicMellinRow γ hb).isClosed_ker
  simpa [(Submodule.starProjection_eq_self_iff.mpr hL)] using
    normalized_row_bound L G (cubicMellinRow γ hb) x 2 (by norm_num)
      (cubicMellinRow_norm_sq_le γ hb) hx1 hG

end MasulloSourceResolution
