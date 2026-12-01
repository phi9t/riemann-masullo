# Verification on Argonaut Insula

The research and verification checkout was based on upstream `ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594`. The fork publication applies the research files to its own main `9c791d74a81f1191d900e6d96f1270acee9b033e`, excluding unrelated upstream workflow changes. The projected trace-norm result, the source completion theorem and the width-integrated result have written proofs. Four component lemmas have standalone Lean proofs.

| File | Kernel-checked statement |
| --- | --- |
| [PeanoCell.lean](PeanoCell.lean) | The signed single-cell trapezoid error is the integral of the second derivative against a quadratic kernel, for functions taking values in any real Banach space. |
| [WallCertificate.lean](WallCertificate.lean) | The Tikhonov energy identity gives the sharp residual estimate. A dual moment controls its regularized representer. A target observation gives an operator-norm lower bound. |

The pinned compiler is Lean 4.36.0. Each declaration's axiom audit returned only `propext`, `Classical.choice`, and `Quot.sound`. The arithmetic arguments and use of the upstream theta range have not been formalized end to end. Verification used focused compiles against the pinned Mathlib cache.

Run from the repository root with that cache available:

~~~sh
lake env lean research/common-metric-projection/PeanoCell.lean
lake env lean research/common-metric-projection/WallCertificate.lean
~~~

The [arithmetic oracle](model/completion_calibration.py) uses rational arithmetic for its finite sums and piecewise-polynomial Peano integrals. The [width calibration](model/wall_calibration.py) compares two quadrature resolutions on an explicitly soluble model. The [replay instructions](model/README.md) use offline uv with managed Python. These check finite calculations separately from the analytic proofs.

The final checkout replay ran on December 1, 2026, request `f226daea88ef4de2a38a57a66ef06cf8`, exit 0. Both Lean files and both calibrations passed. Five exact rational Peano comparisons covered prime products 2 and 6 and both signs of the remainder. The one-prime comparison included seven aligned and four unaligned ceilings. Local document links and display-math delimiters passed a separate check in the same replay.
