# Verification on Argonaut Insula

Reviewed upstream main: `ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594`.

Candidate references: #7854 head `42c0284b94427aab0a7cf46b8d18ac8df567985d`; #7862 head `c0813463290217348d97f613dea703550cad3a03`; #7884 head `64d9855b821c6fe12ee1f357aeaca040637effbd`. The local formulas in GateLedger are from these unmerged candidate revisions.

## Kernel checks

Lean 4.36.0, using the pinned Mathlib cache on Argonaut Insula. The focused compile of the two standalone Lean files completed successfully (the Lean portion of request `27bde885f21e47a9bfbe787a7a80f8e7`; that combined request subsequently failed the first coarse numerical quadrature tolerance, which was corrected by refining the quadrature). The five axiom audits were:

| Lemma | Axioms |
| --- | --- |
| one_gate_partition | propext |
| two_gate_partition | propext |
| rectangular_trace_ledger | propext, Classical.choice, Quot.sound |
| support_lift_trace | propext, Classical.choice, Quot.sound |
| norm_one_sub_prod_le_exp_sum | propext, Classical.choice, Quot.sound |

No sorryAx. Full project build and formalization of the contour theorem are not claimed. The two partition statements apply in any ring, including bounded endomorphisms; the rectangular trace statements are finite-dimensional.

## Independent calibrations

`model/perron_calibration.py` compares the directly summed, polar-centered smooth arithmetic row against the shifted contour integral. The compact spline smoothing has finite regularity, sufficient for the numerical calibration but not the C-infinity law in the theorem. Zeta is evaluated via Euler–Maclaurin and contour quadrature is refined at two resolutions. Six finite cases, Y=13 or 31, M from 128 through 4096, matched to a maximum observed absolute discrepancy of 6.650e-14, with maximum refinement change 1.453e-13. These are floating-point consistency checks, not rigorous error certificates. At one sample the ordinate is the numerical first zeta-zero ordinate; no claim of zero verification is made. In addition the prime-count experiment compared the old log divisor-product bound with the new shifted Euler envelope through Y=1,048,576.

Request `c1b59b56126d49d09221754224e326cc`: exit 0.

`model/finite_gate_calibration.py` samples the rational Tate phase on a periodic 40-point log grid, using one or two primes, local polynomial order 3, wide/narrow exponential weights, a finite right jet flag and a polar-null reflected band. It keeps the convolution and both masks in the specified order and constructs the two projections using their distinct metric weights. Four cases at widths 0.2 and 0.5 had maximum ledger residual 2.222e-15 and maximum polar rank discrepancy 1.368e-15. The independent rank-one leakage witness has a zero quotient block to numerical precision but a nonzero gated trace. This is a discrete consistency check, not convergence of the genuine local or global projections.

Request `9d3b9a7cce7843e2baf0acc834daa918`: exit 0.

## Reproduce

From the repository root with the pinned compiler and Mathlib cache:

```sh
lake env lean research/gated-right-wing/OperatorLedger.lean
lake env lean research/gated-right-wing/EulerProductBound.lean
```

The numerical scripts use only the Python standard library; on the Insula use the managed offline uv invocation:

```sh
cd research/gated-right-wing
rt=/vaso/tools/insula-doom-uv-bc95e5b
uv="$rt/doom-language-tools/uv/uv"
py="$rt/doom-python/managed/cpython-3.12.16-linux-x86_64-gnu/bin/python3"
"$uv" run --offline --no-project --python "$py" model/perron_calibration.py
"$uv" run --offline --no-project --python "$py" model/finite_gate_calibration.py
```

Final focused Lean replay: request `94531cffeba940188fa4866540a3c329`, exit 0, with all five axiom audits and local document link checks.
