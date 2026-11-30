# Contribution specification: dual-row frequency-transition asymptotics

## Objective

Contribute a precise quantitative local estimate to Masullo issue #7353, using the actual rational order-zero dual-row model and the square-root cutoff family from #7854.

The central deliverable is the distinction
\[
\int_{I_B}|s_B|=\frac{C_h}{B}+O(B^{-3}),\quad C_h>0\ (h\ne0),
\qquad
\int_{I_B}s_B=O(B^{-3}).
\]
It explains both the sharp absolute rate and the additional signed cancellation. A separate conditional theorem controls the nuclear transition under a weighted reciprocal-zeta \(L^2\) hypothesis.

## Repository and integration

- Development fork: `phi9t/riemann-masullo`.
- Upstream: `mccorvie/riemann-masullo`; discussion home: issue #7353.
- Initial source base: `258ef88c1fa79f57cefc256f34dd3525d33bb094`.
- Publication parent: `9c791d74a81f1191d900e6d96f1270acee9b033e` (the fork main). Only the new research files are replayed there; its Lean/Mathlib pins match the reviewed upstream source. Unrelated upstream workflow updates are excluded.
- Isolated branch: `research/dual-row-frequency-transition-20261129`.
- Existing dependencies are reviewed in their own pinned sources; no dependency stack is merged solely to write this note.
- #7732 and #7748 are reused for their existing lower-window results. This contribution does not replace or claim authorship of their trace-class lift.
- Source and proof drafts live under `research/dual-row-transition/` until the appropriate validation is complete. No change is made to the project's RH/GRH targets, assumptions, dependency pins, or statement inventory.
- No issue-closing claim accompanies this partial result.

## Mathematical contract

All quantifiers, normalizations, and definitions are in README.md. The first version fixes real, even sources and the \(2\pi\) Fourier convention.

| ID | Statement | Logical status |
|---|---|---|
| T1 | Uniform local profile \(s_B(a+v)=-(32/81)B^{-1}e^{-v}G(v)+O_h(B^{-3})\) | Classical proof supplied |
| T2 | Absolute mass \(C_h/B+O_h(B^{-3})\), with \(C_h>0\) for nonzero test | Classical consequence of T1, plus positivity proof |
| T3 | Signed transition integral \(O_h(B^{-3})\) | Classical consequence of T1 and both polar moments |
| T4 | Column bound \(\|E^cf_{u,L}-Ef_u\|_{H_\alpha}\lesssim B^{2\alpha-1/2}\) | Classical proof supplied |
| T5 | Nuclear transition \(O(\sqrt{\mathcal J_\beta}B^{2\alpha-1/2-\beta})\) under explicit \(\mathcal J_\beta<\infty\) and exponent range | Conditional classical theorem |
| F1 | Uniform Fourier inverse bound for measurable clipping masks with modulus at most one | Initial formal support target |
| F2 | Actual reciprocal spatial plateau and exact lower-mask moments | Next formal support targets |
| F3 | Weighted primitive integral expressed by the two polar moments | Next formal cancellation target |
| F4 | Full theta-space interpretation of T1--T5 | Not claimed formalized; existing dual construction is classical |

Uniformity in T1--T3 is over the smooth probability laws with the prescribed support intervals and all row parameters in the bounded transition layer. The flat calculation also extends to nonsmooth probability laws. The constants in the scalar formulas are independent of theta width, while the theta identification is made separately at each width.

## Existing facts versus this refinement

The dual-row note supplies the actual row construction and the centered pairing. The edge note already supplies qualitative negligibility of the local changing-row region. The new refinement presented here is the explicit leading profile, its strictly positive absolute coefficient, and the cancellation of its signed integral.

This is a novelty comparison against the cited source passages, not a priority claim against all unpublished work. Sources and pinned revisions are recorded in sources.json.

## Acceptance criteria

### Classical contribution

1. The exact cutoff geometry, Fourier normalization, dilation, and centering are stated.
2. The theorem is first proved for the flat scalar; its theta interpretation names the existing classical input.
3. All three errors are quantified separately: lower spatial smoothing \(O(B^{-5})\), lower Taylor remainder \(O(B^{-3})\), and row smoothing \(O(B^{-4})\) after integration scale. The upper tail is \(O(B^{-9/2}(1+\log B)^3)\).
4. The positive coefficient and the signed polar cancellation are proved.
5. Conditional nuclear control never assumes or claims unconditional finiteness of \(\mathcal J_\beta\).
6. Independent review checks at least normalization, endpoints, law uniformity, conjugation, the two moment signs, and the distinction between scalar and nuclear estimates.

### Formal support

1. Use the current repository's Lean and Mathlib pins.
2. Candidate proofs use actual Fourier/integration definitions; do not assume the desired conclusion under an interface hypothesis.
3. No new admitted proofs, axioms, opaque declarations, build-time execution, or target-statement edits.
4. Record exact source hash, command, compiler exit, diagnostics, and transitive axiom report before calling a candidate kernel-checked.
5. Respect the current Argonaut execution/ownership protocol. A blocked compiler leaves an explicitly unverified source candidate; it does not justify host Lean, detachment, or an execution bypass.
6. Move a candidate into an automatically built module only after the relevant check succeeds; repository-wide integration checks remain a later gate before an upstream proof submission.

## Work sequence

1. Write and review the full classical note. **Started in this contribution.**
2. Implement F1 and map F2/F3 to existing APIs. Validate only through the approved Insula lane.
3. Prove the exact finite-stage correction needed after theta Gram projection; the full trace-zero scalar cannot simply be reused after projection.
4. Investigate a paired Hilbert--Schmidt factorization of the corrected transition and edge kernels. Prefer retaining both legs' cancellation to paying unproved reciprocal-zeta bounds.
5. Establish the width-dependent transfer separately, with both reflected exterior contributions and the correct lost boundary multiplicities retained.

No completion dates or background schedule are imposed.

## Excluded conclusions

This work does not identify the complete global and local operators, eliminate the surviving global exterior term, prove the full local-to-global comparison, provide width-uniform bounds for all moving factors, or prove RH/GRH.

The conditional \(L^2\) route is not an assumption added to the project's main proof. In particular, proving \(\mathcal J_\beta<\infty\) for every positive \(\beta<1/2\) would already exclude every right-hand zero.

## Review and publication state

See REVIEW.md and validation.json for observed results. A source draft, a classical argument, a numerical check, a Lean compile, an axiom audit, and an upstream integration check are recorded as distinct evidence.
