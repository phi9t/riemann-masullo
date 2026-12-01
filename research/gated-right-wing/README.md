# Growing-prime right-quotient completion and the physical gate ledger

Research contribution for Masullo §12.3 (p. 514), Theorem 12.5.1.1 (pp. 519–520), and upstream issues #7353 and #5571.

This is a partial analytic result. It does not close an existing sorry, assert RH, or replace the intrinsic local orbital operator by an inherited projection.

| Item | Status |
| --- | --- |
| [GrowingRightQuotient.md](GrowingRightQuotient.md) | Written proof: trace-norm estimate on the genuine right spectral quotient, for a growing prime set and a smoothed arithmetic ceiling at log M of order sqrt(Y). Includes shrinking auxiliary smoothing. |
| [GateLedger.md](GateLedger.md) | Written exact finite rectangular comparison of the actual local and inherited global constructions; the off-diagonal terms are retained. |
| [OperatorLedger.lean](OperatorLedger.lean) | Four kernel-checked algebraic component lemmas. |
| [EulerProductBound.lean](EulerProductBound.lean) | One kernel-checked elementary Euler-product bound. |
| [Verification.md](Verification.md) | Reproducible focused Lean and numerical checks. |
| [PR.md](PR.md) | Proposed focused review handoff, including the unresolved obligations. |

This follows [the fixed-prime completion checkpoint](https://github.com/phi9t/riemann-masullo/tree/08d3cbf778f3d956863a1f5b5b9d28fe2e5d506f/research/common-metric-projection). The new proofs cite upstream main and the candidate local and global trace constructions by pinned revision. They do not depend on adding a new theorem to the existing main-line proof graph.

The outstanding step is an actual signed estimate of the cross-construction projection defect together with the physical gate-removal and polar terms. The arithmetic smoothing and the physical radius-law masks are distinct.
