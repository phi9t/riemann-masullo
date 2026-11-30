# Review and verification record

## Classical mathematical review

Two independent AI mathematical review passes checked the derivation and then read the exact written README and specification. These are mathematical source reviews, not human peer review or Lean verification.

Both accepted the main scalar statements and proofs:

- The normalized even Fourier transform gives the factor two and \(f(0)=32/81\).
- The row orientation and canonical centering agree with the actual dual-row model.
- Lower spatial smoothing contributes \(O(B^{-5})\); the even Taylor remainder is \(O(B^{-3})\); row smoothing contributes \(O(B^{-4})\) after the integration scale.
- The upper tail is \(O(B^{-9/2}(1+\log B)^3)\).
- Both polar moments have the correct signs, so the leading signed coefficient cancels.
- The absolute coefficient is positive for each nonzero real compact test.
- The column bound and the conditional nuclear exponent are correct.
- The reciprocal-zeta condition is an additional hypothesis, not a proved consequence of generic-width bounds.
- No global exterior cancellation, finite Gram exhaustion, or RH/GRH conclusion is inferred.

The exact initial artifacts reviewed were:

| File | Reviewed SHA-256 |
| --- | --- |
| README.md | 7b6d6c10e4334f96c4c77c87735218e8eeabb81a28f86b36ebd7041ed0af811d |
| SPEC.md | 521c53d21c8b3bbd47843c298ffe2b1d647ef727a9507481847bb1e7d9d25900 |

The requested final clarifications were applied: additive versus logarithmic Mellin transforms are defined separately; existence of the trace-class Bochner integral is stated; Markdown code spans in the specification are repaired. These changes do not alter T1--T5. Final file hashes are recorded in validation.json.

## Formal support status

ClippedFourierRow.lean contains three source candidates with complete proof terms using existing Mathlib APIs. Its APIs were read at the repository's pinned Mathlib revision, including Integrable.bdd_mul, Real.fourierInv_eq_fourier_neg, and Real.norm_fourier_le_integral_norm.

The candidate has **not been compiled**. There is no compiler receipt or transitive axiom audit. Source inspection for forbidden constructs is not a replacement for either.

The candidate remains under research/ so it does not add an unverified module to the automatically built library.

## Execution observation

A fresh read-only check of the configured native Argonaut execution lane returned exit 78, state operator_context_required, with the required systemd user manager unobserved. No proof was submitted and no service was changed.

That check concerned the existing native activation packet; it is an execution-context observation, not a validation of this contribution's new inputs. The new source has a separate verification plan. Raw operational evidence is retained outside this public source tree.

The current native activation runbook requires the normal service-user manager context and disallows host Lean, detached workers, alternate bus/namespace paths, or direct job-service bypasses. This contribution preserves that boundary.

## Next check

Once the approved native execution context is available, freeze this contribution's source and dependency inputs as its own proof job, compile the Fourier candidate with the pinned repository options, and audit the three declarations. Do not submit the unrelated existing Compact79 packet as this contribution's verification.
