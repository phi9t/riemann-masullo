module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.AnnularColumn
public import RiemannMasullo.Ch12_TraceGeometric.ThetaLiftCost

/-! An order-three projection inequality for the rational radial shell and the
centered profiles of Masullo's native polar-free adelic theta sources. -/

@[expose] public noncomputable section
open MeasureTheory NumberField IsDedekindDomain Set Function Real
open scoped Topology InnerProductSpace ContDiff NNReal NumberField.AdeleRing

namespace MasulloSourceResolution

local notation "H₃" => Lp ℂ 2 (volume : Measure ℝ)
local notation "Cℚ" => IdeleClassGroup (𝓞 ℚ) ℚ
local notation "Iℚ" => IdeleGroup (𝓞 ℚ) ℚ

/-- Radial columns of smooth even rational unit-shell sources of integral zero. -/
def shellSources (R b : ℝ) : Set H₃ := {y | ∃ a : ℝ → ℂ,
  ContDiff ℝ (⊤ : ℕ∞) a ∧ Function.Even a ∧
  (∀ t, |t| ∉ Icc (exp (-R)) (exp R) → a t = 0) ∧ (∫ t : ℝ, a t) = 0 ∧
  (y : ℝ → ℂ) =ᵐ[volume] cubicColumn b (unitShellColumn a)}

/-- L² representatives of profiles from a specified family of polar-free adelic sources. -/
def thetaSources (χ : PontryaginDual Cℚ) (τ : ℝ≥0ˣ →ₜ* Iℚ) (b : ℝ)
    (A : Set (RiemannMasullo.adelePolarSubspace ℚ)) : Set H₃ := {y | ∃ f ∈ A,
  (y : ℝ → ℂ) =ᵐ[volume] cubicColumn b (RiemannMasullo.centeredLogThetaLift χ τ f)}

/-- Squaring the half density gives exactly the native symmetric Sobolev weight
at polynomial order three, including the endpoint of zero exponential width. -/
theorem cubicColumn_sq_native_weight {b : ℝ} (hb : 0 ≤ b) (u : ℝ → ℂ) (t : ℝ) :
    ‖cubicColumn b u t‖^2 =
      RiemannMasullo.intervalSobolevDensity (-b) b 3 t * ‖u t‖^2 := by
  have hh : max (exp (2 * -b * t)) (exp (2 * b * t)) = exp (2*b*|t|) := by
    rcases le_total 0 t with ht | ht
    · rw [abs_of_nonneg ht,max_eq_right]
      exact Real.exp_le_exp.mpr (by nlinarith [mul_nonneg hb ht])
    · rw [abs_of_nonpos ht,max_eq_left]
      · congr 1; ring
      · exact Real.exp_le_exp.mpr (by nlinarith [mul_nonpos_of_nonneg_of_nonpos hb ht])
  change _ = (max (exp (2 * -b * t)) (exp (2 * b * t)) * (1+t^2)^((3:ℝ)/2)) * ‖u t‖^2
  rw [hh,cubicColumn,norm_mul,Complex.norm_real,Real.norm_eq_abs,mul_pow,sq_abs,mul_pow,
    ← Real.rpow_mul_natCast (by positivity : 0 ≤ 1+t^2)]
  rw [← Real.exp_nat_mul]
  norm_num
  ring_nf
  simp

/-- A compact continuous probe has a genuine L² half-density representative at every width. -/
theorem cubicColumn_memLp {u : ℝ → ℂ} (hc : Continuous u) {R : ℝ}
    (hu : ∀ t ∉ Icc (-R) R, u t = 0) (b : ℝ) : MemLp (cubicColumn b u) 2 volume := by
  have hw : Continuous (fun t : ℝ ↦ (1+t^2)^((3:ℝ)/4)) :=
    (show Continuous (fun t : ℝ ↦ 1+t^2) by fun_prop).rpow_const
      (fun t ↦ Or.inl (show 1+t^2 ≠ 0 by positivity))
  have hc' : Continuous (cubicColumn b u) := by unfold cubicColumn; fun_prop
  have hs : HasCompactSupport (cubicColumn b u) := HasCompactSupport.intro (isCompact_Icc (a := -R) (b := R))
    (fun t ht ↦ by simp [cubicColumn, hu t ht])
  exact hc'.memLp_of_hasCompactSupport hs

/-- A critical-line zero of the native continued completed Hecke function forces
a signed discrepancy of at least one half. The local source and its membership in
the chosen annulus are constructed from the physical probe. Global annihilation
comes from the native theta Mellin identity for every source in A. -/
theorem rational_theta_projection_half (χ : PontryaginDual Cℚ) (τ : ℝ≥0ˣ →ₜ* Iℚ)
    (hτ : RightInverse τ (RiemannMasullo.ideleNorm ℚ)) (A : Set (RiemannMasullo.adelePolarSubspace ℚ))
    {γ b R : ℝ} (hb : 0 ≤ b)
    (hz : 0 < meromorphicOrderAt (RiemannMasullo.continuedCompletedHeckeL χ)
      ((γ : ℂ) * Complex.I + 1/2))
    (u : ℝ → ℂ) (hc : ContDiff ℝ (⊤ : ℕ∞) u) (hu : ∀ t ∉ Icc (-R) R, u t = 0)
    (hpolar : (∫ t : ℝ, exp (t/2) • u t) = 0)
    (hn : (∫ t : ℝ, u t * Complex.exp ((γ : ℂ) * Complex.I * t)) = 1) :
    let x := (cubicColumn_memLp hc.continuous hu b).toLp (cubicColumn b u)
    let L := (Submodule.span ℂ (shellSources R b)).topologicalClosure
    let G := (Submodule.span ℂ (thetaSources χ τ b A)).topologicalClosure
    (1/2 : ℝ) ≤ (⟪x,(L.starProjection - G.starProjection) x⟫_ℂ).re := by
  intro x L G
  have hx : (x : ℝ → ℂ) =ᵐ[volume] cubicColumn b u := (cubicColumn_memLp hc.continuous hu b).coeFn_toLp
  obtain ⟨a,ha,he,hs,hm,hcol⟩ := exists_unitShell_source u hc hu hpolar
  apply cubic_closed_span_half γ hb (shellSources R b) (thetaSources χ τ b A) x
  · exact ⟨a,ha,he,hs,hm,hcol ▸ hx⟩
  · exact (cubicMellinRow_apply_column γ hb x u hx).trans hn
  · rintro y ⟨f,_,hy⟩
    exact (cubicMellinRow_apply_column γ hb y _ hy).trans
      (RiemannMasullo.centeredLogThetaLift_integral_eq_zero χ τ hτ f hz)

end MasulloSourceResolution
