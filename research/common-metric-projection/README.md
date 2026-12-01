# Rational theta-source completion at positive Sobolev order

At Masullo's wide endpoint, a finite rational coprime dilation sum has a signed return supported near the moving source boundary for compact inputs. Keeping this term gives convergence in trace norm after convolution on the genuine wide spectral input. The limiting output belongs to the global theta space. The residue of the ceiling modulo the finite primes contributes another explicit term at positive Sobolev order.

| Result | Proof |
| --- | --- |
| At wide half-width 1/2 the genuine doubly projected error is $O(M^{-1}\langle\log M\rangle^{s/2})$ for aligned ceilings. The first Bernoulli correction improves the power to $M^{-3}$. The first rate is also available at every integer ceiling after its phase correction. | [Projected trace-norm estimate](ProjectedCompletion.md) |
| Completion of actual local polar-free source columns gives the signed periodic kernel, a sharp weighted-norm asymptotic, and an exact endpoint polar moment. | [Source calculation](SourceCompletion.md) |
| In the rational common-metric model, recovery on every compact interior width interval with a regularizer polynomially small in the physical radius is equivalent to classical RH. | [Width-integrated estimate](MellinWall.md) |
| A full integer-lattice oracle checks the continuum and residue terms. A separate one-moment model checks the width resolution limit. | [Arithmetic checks](model/completion.md) · [Width checks](model/README.md) |
| Lean checks the signed trapezoid identity for a single cell and three regularization lemmas. | [Verification and replay](Verification.md) |

The finite-prime set is fixed in the trace-norm limit. The estimates display its effect on the constants. The outstanding main-line problem is the signed comparison with the intrinsic orbital trace after the manuscript's physical cutoffs. [Upstream #5571](https://github.com/mccorvie/riemann-masullo/issues/5571) · [Maintainer's inventory](https://github.com/mccorvie/riemann-masullo/issues/7349)
