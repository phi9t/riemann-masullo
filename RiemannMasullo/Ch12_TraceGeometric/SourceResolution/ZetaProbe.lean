module

public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.NativeThetaProjection
public import RiemannMasullo.Ch12_TraceGeometric.SourceResolution.ProbeConvolution
public import RiemannMasullo.Ch13_ZerosHecke.Targets

/-! One compact probe, independent of the aperture and width, at a critical-line
zero of Mathlib's Riemann zeta function. -/
@[expose] public noncomputable section
open MeasureTheory NumberField IsDedekindDomain Set Function Real RiemannMasullo
open scoped Topology InnerProductSpace NNReal NumberField.AdeleRing

namespace MasulloSourceResolution

local notation "H₃" => Lp ℂ 2 (volume : Measure ℝ)
local notation "Cℚ" => IdeleClassGroup (𝓞 ℚ) ℚ

/-- On the positive half-plane, the trivial rational completed Hecke function
and Mathlib’s Riemann zeta function have the same meromorphic order. -/
theorem rational_completed_order_eq_zeta {s : ℂ} (hs : 0 < s.re) :
    meromorphicOrderAt (continuedCompletedHeckeL (1 : PontryaginDual Cℚ)) s =
      meromorphicOrderAt riemannZeta s := by
  have hm : MeromorphicOn riemannZeta univ := by
    simpa only [DirichletCharacter.LFunction_modOne_eq] using
      meromorphic_dirichletLFunction (1 : DirichletCharacter ℂ 1)
  exact (meromorphicOrderAt_finiteHeckeL_continuation (1 : PontryaginDual Cℚ) hm
    (fun z ↦ (dedekindZeta_rat_eq_riemannZeta z.property).symm.trans
      (finiteHeckeL_one_eq_dedekindZeta z).symm) hs).symm

private theorem completed_order_pos_of_zeta_zero {s : ℂ} (hpos : 0 < s.re)
    (hs : s ≠ 1) (hz : riemannZeta s = 0) :
    0 < meromorphicOrderAt (continuedCompletedHeckeL (1 : PontryaginDual Cℚ)) s := by
  rw [rational_completed_order_eq_zeta hpos]
  have ha := analyticOn_riemannZeta s hs
  exact lt_of_le_of_ne ha.meromorphicOrderAt_nonneg
    (fun h ↦ ha.meromorphicNFAt.meromorphicOrderAt_eq_zero_iff.mp h.symm hz)

/-- For each critical-line zeta zero and positive support radius, there exists one
smooth, doubly polar-free, unit-moment probe working for every larger source
aperture, every nonnegative width, and every chosen family of native global
polar-free adelic sources. The canonical rational norm section is used. -/
theorem zeta_zero_fixed_convolution_half (γ : ℝ)
    (hz : riemannZeta ((1/2:ℂ)+(γ:ℂ)*Complex.I) = 0) {D : ℝ} (hD : 0 < D) :
    ∃ u : ℝ → ℂ, (∃ h : ℝ → ℂ, ContDiff ℝ (⊤ : ℕ∞) h ∧ tsupport h ⊆ Ioo 0 (D/2) ∧
      (∫ t : ℝ, h t * Complex.exp ((1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, h t * Complex.exp ((-1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, h t * Complex.exp ((γ:ℂ)*Complex.I*t)) = 1 ∧ u = logConvolution h h) ∧
      ContDiff ℝ (⊤ : ℕ∞) u ∧ tsupport u ⊆ Ioo 0 D ∧
      (∫ t : ℝ, u t * Complex.exp ((1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, u t * Complex.exp ((-1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, u t * Complex.exp ((γ:ℂ)*Complex.I*t)) = 1 ∧
      ∀ {R b : ℝ}, D ≤ R → 0 ≤ b → ∀ A : Set (adelePolarSubspace ℚ),
        ∃ x : H₃, (x : ℝ → ℂ) =ᵐ[volume] cubicColumn b u ∧
        let L := (Submodule.span ℂ (shellSources R b)).topologicalClosure
        let G := (Submodule.span ℂ (thetaSources 1 ⟨canonicalIdeleNormSection ℚ, canonicalIdeleNormSection_continuous ℚ⟩ b A)).topologicalClosure
        (1/2 : ℝ) ≤ (⟪x,(L.starProjection - G.starProjection) x⟫_ℂ).re := by
  obtain ⟨h,hh,hhs,hhp,hhm,hhn,hc,hs,hp,hm,hn⟩ := exists_convolved_polar_probe γ hD
  let u := logConvolution h h
  refine ⟨u,⟨h,hh,hhs,hhp,hhm,hhn,rfl⟩,hc,hs,hp,hm,hn,?_⟩
  intro R b hR hb A
  have hu (t : ℝ) (ht : t ∉ Icc (-R) R) : u t = 0 := by
    apply notMem_support.mp
    intro h
    have hi := hs (subset_closure h)
    exact ht ⟨by linarith [hi.1],by linarith [hi.2]⟩
  have hpolar : (∫ t : ℝ, exp (t/2) • u t) = 0 := by
    apply Eq.trans _ hp
    apply integral_congr_ae (ae_of_all _ fun t ↦ ?_)
    rw [Complex.real_smul, Complex.ofReal_exp, Complex.ofReal_div, Complex.ofReal_ofNat, mul_comm]
    congr 2
    ring
  let s := (γ:ℂ)*Complex.I + 1/2
  have hsre : s.re = 1/2 := by simp [s,Complex.add_re,Complex.mul_re]
  have hs1 : s ≠ 1 := by intro h; rw [h,Complex.one_re] at hsre; norm_num at hsre
  have hord := completed_order_pos_of_zeta_zero (s := s) (by rw [hsre]; norm_num) hs1
    (by simpa only [s,add_comm] using hz)
  let x := (cubicColumn_memLp hc.continuous hu b).toLp (cubicColumn b u)
  refine ⟨x, (cubicColumn_memLp hc.continuous hu b).coeFn_toLp,?_⟩
  exact rational_theta_projection_half (1 : PontryaginDual Cℚ)
    ⟨canonicalIdeleNormSection ℚ, canonicalIdeleNormSection_continuous ℚ⟩ (canonicalIdeleNormSection_rightInverse ℚ)
    A hb hord u hc hu hpolar hn

/-- The aperture-independent projection bound with the compact probe exposed as
a single physical input. -/
theorem zeta_zero_fixed_probe_half (γ : ℝ)
    (hz : riemannZeta ((1/2:ℂ)+(γ:ℂ)*Complex.I) = 0) {D : ℝ} (hD : 0 < D) :
    ∃ u : ℝ → ℂ, ContDiff ℝ (⊤ : ℕ∞) u ∧ tsupport u ⊆ Ioo 0 D ∧
      (∫ t : ℝ, u t * Complex.exp ((1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, u t * Complex.exp ((-1/2:ℂ)*t)) = 0 ∧
      (∫ t : ℝ, u t * Complex.exp ((γ:ℂ)*Complex.I*t)) = 1 ∧
      ∀ {R b : ℝ}, D ≤ R → 0 ≤ b → ∀ A : Set (adelePolarSubspace ℚ),
        ∃ x : H₃, (x : ℝ → ℂ) =ᵐ[volume] cubicColumn b u ∧
        let L := (Submodule.span ℂ (shellSources R b)).topologicalClosure
        let G := (Submodule.span ℂ (thetaSources 1 ⟨canonicalIdeleNormSection ℚ, canonicalIdeleNormSection_continuous ℚ⟩ b A)).topologicalClosure
        (1/2 : ℝ) ≤ (⟪x,(L.starProjection - G.starProjection) x⟫_ℂ).re := by
  obtain ⟨u,_,hu⟩ := zeta_zero_fixed_convolution_half γ hz hD
  exact ⟨u,hu⟩

end MasulloSourceResolution
