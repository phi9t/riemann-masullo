# Research strategy for the Masullo exterior-zero comparison

The objective is to establish the omitted-zero trace statement in Masullo, Theorem 12.5.1.1, pp. 519–520, for the number fields and characters in the upstream statement. The upstream inventory identifies this as the one open dependency of the seven target statements. The rational principal channel is the first case. A result in this channel must be transported to each further arithmetic setting before it can enter the general theorem. [Upstream inventory](https://github.com/mccorvie/riemann-masullo/issues/7349) · [Exterior-zero statement](https://github.com/mccorvie/riemann-masullo/issues/5571) · [Seven targets](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/Main.lean)

| Mission | Deliverable and acceptance criterion | Status |
|---|---|---|
| M01. Sharp arithmetic completion | Identify the limiting theta kernel and bound the sharp finite-to-limit replacement between the two physical masks. Preserve the signs of every translated test and the continuum correction. | Written rational result and four kernel-checked arithmetic lemmas. External mathematical review and full analytic formalization remain. [Manuscript](https://github.com/phi9t/riemann-masullo/blob/a2728a3b46e826b00230f58ef8dcd841202ff9f2/research/sharp-gated-dilations/SharpSpatialCompletion.tex) |
| M02. Insert one prime at the reflected boundary | Transport the signed fiber blocks through the prior Tate factors, spatial mask and probe. Sum the insertion errors on a common cofinal path, with the moving polar-free projection accounted for. | Written theorem for the rational principal type. Six kernel-checked coefficient and matrix statements. [Prime insertion](prime-insertion/PrimeInsertion.md) · [Intrinsic positive order](prime-insertion/WeightedProjection.md) |
| M03. Recover the global wide-metric spectral observation | Prove a uniform return estimate **after the actual nuclear observation** on an aperture and prime path admissible for M04. Give the rate, the allowed tests and the zero multiplicities. | Written result in the rational principal type with both physical masks and all nontrivial zero jets. The physical spatial taper has bounded variation, which also gives the unobserved trace-norm estimate for $PZ$ and the original geometric operator ordering. [Physical return](signed-comparison/PhysicalReturn.md) · [Wide return](global-wide-return/WideReturn.md) · [Contour lift](global-wide-return/ContourLift.md) |
| M04. Match the signed local and global traces | Use one normalized family of global tests. Identify its local radial profiles at every stage. Combine the translated arithmetic sum, continuum return, Euler prime terms, global spectral trace and both polar Mellin terms on one path. Control the combined remainder for the Abel test.  | Partial. Two finite local traces at one arithmetic modulus recover the original first-prime input to summable error. The original wide trace also has a one-band representation using arbitrarily high fixed prime powers. The global narrow-strip comparison remains open. [Two-stage recovery](signed-comparison/TwoStagePrimeRecovery.md) · [Common-band calibration](signed-comparison/CommonLevelCalibration.md) · [Sharp signed calibration](signed-comparison/SharpSeamCalibration.md) |
| M05. Exclude exterior zeros over the rationals | Derive the geometric signed bound required by an exterior-zero criterion, verify the criterion's hypotheses for every required width, and use functional-equation symmetry.  | Partial. Each hypothetical right-of-line zero forces both signs of an ordinary-prime excess for every prescribed short interval length on every sufficiently large fixed-ratio window. The required independent one-sided estimate on the two local traces remains open. [Short prime intervals](prime-moments/ShortPrimeIntervals.md) · [Fixed-window width](prime-moments/CompactZeroFilter.md) · [Frequency recovery](prime-moments/GaussianFrequency.md) |
| M06. Extend the proof to the general Hecke setting | Handle nonprincipal and ramified characters, real and complex places, conductors, Haar factors, units and multiplicities. Establish exactly the uniformity required by each quantifier.  | Partial. The exact first-prime residue recovers each critical-line order after a possible half-unit contribution from a square pole. The independent signed bound remains open for each fixed character. [Hecke boundary residues](prime-moments/HeckeBoundaryResidues.md) · [Prime-ideal criterion](prime-moments/HeckePrimeIdeals.md) · [Smooth cutoff](character-insertion/SmoothIdealCutoff.md) |
| M07. Integrate and audit | Preserve the seven upstream statements, run the full build and comparator, audit transitive axioms, and obtain independent mathematical review. | Open. Focused Lean replays validate component lemmas. The global seven-target dependency on exterior zeros remains. [Verification of the new results](prime-moments/Verification.md) · [Earlier checks](signed-comparison/Verification.md) |

## The M03 estimate on a common path

Let $P$ be the actual global spectral projection on the rational principal wide space, $C_\phi$ convolution by a fixed compact smooth observing test, and $Z$ the polar-corrected sharp arithmetic sum with the two physical cutoffs in their original order. With $D=\min(T,\log M)$, the M03 theorem bounds $\|PC_\phi Z\|_1$ by $A\exp(B(1+Y)\log(2+Y)-c\sqrt D)$. It includes all nontrivial zeros with full multiplicity and is uniform in the two sets of primes up to $Y$ and the two admissible radius laws. Taking $T=\log M=(1+Y)^3$ suffices for this return and the flat M02 estimate. The larger positive-order aperture in M02 also meets the M03 bound for fixed tests. The full observed estimate is a written proof. [Theorem and proof](global-wide-return/WideReturn.md)

The proof uses one rectangle per height interval to interpolate the zero jets. Shrinking the auxiliary metric separately for each rectangle pays for both physical cutoff errors. Mellin decay of the observer sums the rectangles back in the original metric. The physical spatial variation supplies the missing estimate for $(I-P)C_\phi PZ$. The wide-space estimate controls the completed input. The original detector, whose Mellin values on the zero rows generally survive, requires the narrow comparison below.

## What M02 contributes to M04

For a fixed compact probe, the new prime contribution is a finite prime-power sum. The sum of the errors is exponentially small in $\sqrt Y/\log Y$ at log aperture $T\ge D\sqrt Y$ in the flat polar-free trace. In positive polynomial order the separate estimate on the changing intrinsic projection gives a summable error for a larger explicit polynomial $T$. For the moving sharp arithmetic completion the flat theorem keeps the entire translated sum and its continuum correction together. Its limiting response is an explicit prime-power sampling of the coprime theta column. The normalized pushforward and both polar rows are now explicit. On deeper polynomial apertures the intrinsic moving-metric argument also transfers the flat trace under the stated band identifications. [Moving probe at positive order](signed-comparison/MovingMetric.md)

## The remaining signed estimate

For one fixed real seed supported strictly between $0$ and $\log 2$, compact Gamma averages give a finite first-prime sum $\Pi_{N,b}$. With $\Theta=\sup_\rho(\Re\rho-1/2)$, its negative part satisfies
$$
 \Theta=\lim_{b\to\infty} b\limsup_{N\to\infty} N^{-1}
       \log(1+\max(0,-\Pi_{N,b})).
$$
A one-sided lower bound $-C_b\exp(\epsilon_b N/b)$ with $\epsilon_b\to0$ along unbounded integers $b$ would exclude all exterior rational zeta zeros. Compare this with the sharp completion, whose full complementary-prime sum at $y=\lambda\log Y$ has size $Y e^{y/2}/(\log Y)^2$ for a primitive with nonzero upper moment. The [averaged version](signed-comparison/GammaTail.md) persists for the actual Gamma test. An argument using the completion must identify whatever offsets that term and must still connect to the original probe. At a fixed sieve endpoint the entire bilateral translation orbit recovers each original zero row, but the divisor in that recovery can tend to zero and the measured window excludes part of the orbit. [Translation recovery](signed-comparison/TranslationRecovery.md) The single-sequence [diagonal criterion](prime-moments/DiagonalMoments.md) asks for a one-sided bound on signed arithmetic averages using only primes through the index. [Unsigned norm asymptotic](signed-comparison/UnsignedSize.md) · [First-prime moments](prime-moments/GammaMoments.md)

Seven calibrated sieve endpoints now cancel six translation derivatives of the actual completed local tail on the compact diagonal Gamma probes. The resulting absolute error, even inside the Gamma average, is $O_H(1/[b(\log b)^2])$ and is summable in $b$. The seven local traces belong to different primorials. The missing geometric step is to compare that combination with the narrow trace of the single original detector. [Endpoint calibration](signed-comparison/CalibratedEndpoints.md)

A simpler two-endpoint calculation cancels the leading arithmetic term. Fix $c>1$, keep the same translation $y=\lambda\log Y$, and form $(c\mathcal E_Y(y)-\mathcal E_{cY}(y))/(c-1)$. The two normalized weights sum to one, so the combination of original detectors is the original detector. The locally uniform Buchstab asymptotic gives $\mathcal E_{cY}(y)/\mathcal E_Y(y)\to c$, since $y/\log(cY)\to\lambda$. The combination is therefore little-oh of the single-endpoint scale. A bound of this relative size can still grow exponentially with the translation. To use such a combination one must both bound the surviving terms on the scale of the diagonal criterion and transfer across the changing arithmetic moduli.

## A sufficient estimate on selected scales

Fix any real sequence $T_k\to\infty$, put $L_k=\tfrac12\log(1+T_k)$ and use the compact detector and positive Gauss weights of the sparse criterion. The next sufficient arithmetic step is
$$
 \sup_{\lfloor T_k-L_k\rfloor\le n<\lceil T_k+L_k\rceil}
 e^{-\epsilon n}\sum_j q_{nj}\left(\sum_p \frac{\log p}{\sqrt p}H(\log p-n-x_{nj})\right)_{-}
 =O_{H,\epsilon}(1)\qquad(\epsilon>0).
$$
The supremum is over complete unit blocks, and it is enough to establish this along one chosen sequence of centers. The xi-kernel convolution proves that any off-line zero makes the left side unbounded along every such sequence for some positive $\epsilon$. The unconditional smooth-test estimate still has leading exponential rate $1/2$ in log scale. [Window theorem](prime-moments/WindowOscillation.md) · [Explicit smooth-test estimate](prime-moments/SparseObservation.md)

## The signed estimate on one primorial

Let $C_{b,y}$ be the calibrated finite input and $Z_b<Y_b$ the two reflected prime cutoffs of [two-stage recovery](signed-comparison/TwoStagePrimeRecovery.md). Choose $Y_b=b$ and six calibration equations. Both reflected sets and the arithmetic sieve use only primes through $b$. The physical masks and arithmetic modulus are held fixed within the difference. Put
$$
 d_b=\int_{I_b}\Re\big(t_{Y_b}(C_{b,y})-t_{Z_b}(C_{b,y})\big)\,d\Gamma_b(y).
$$
The sum over $b$ of the absolute arithmetic comparison errors is finite. A proof that
$$
 \frac1X\sum_{b_0\le b\le X} d_b\ge -C_\epsilon X^\epsilon
 \qquad(\epsilon>0)
$$
would exclude the rational exterior zeros by the ordinary-prime criterion. The finite observations $d_b$ have both signs in every sufficiently late fixed-ratio interval for some ratio. A pointwise monotonicity argument would therefore fail. The question is what prevents the negative index means from growing as a positive power. A calibrated vanishing signed local trace can have absolute Gamma mean of order $b^2/(\log b)^{3/2}$, so taking its modulus before averaging loses the cancellation. [Sharp cutoff and absolute mean](signed-comparison/SharpSeamCalibration.md)

A second result controls the complete **reconstructed rational real-place** trace on a prime-free fixed interval by $CB^N/(N!)^2$. There the remaining global term includes the exterior spectral subsum and, for the two-ended source-band observation, the exterior projection. These are the specific terms still to compare with the printed trace. [Fixed-interval wall filters](tate-wall/ArchimedeanWallFilter.md)

## A signed source projection test with both physical masks

At zero exponential half-width and polynomial order 3, a fixed pole-free compact probe with unit Mellin moment at a known line zero gives a lower bound of $1/2-o(1)$ on one signed matrix element of the local-minus-global source projection. The estimate survives both physical masks on a cofinal growing-prime path. The full orbital trace also has other source directions and polar terms. For a divided theta probe the actual finite global source distance has a matching upper and lower bound that resolves the effect of the multiplicity. [Gated matrix element](theta-source-resolution/GatedProbe.md) · [Multiplicity and common source aperture](theta-source-resolution/SourceResolution.md)

The formal results for this step now include the fixed convolved probe and its ungated order-three bound at a critical-line zeta zero. At a multiple completed zero, Lean also proves the finite-radius lower distance bound for upper-supported native theta trials and a normalized target with the stated moment and Hilbert-space hypotheses. The specific divided target, its matching tapered trial and the actual Tate-mask tail bound remain to be formalized. [Lean theorems and replay](theta-source-resolution/Verification.md)

## Remaining manuscript repairs

Use the upstream issue inventory to distinguish dependencies of the targets from additional manuscript claims. Basis lifts and shell weights, positive-width spectral exhaustion, multiplicity assumptions and cross-prime separation each have separate hypotheses. For a refuted printed claim, preserve the counterexample and identify the weaker statement actually used downstream. [Upstream inventory and status changes](https://github.com/mccorvie/riemann-masullo/issues/7349)

A new upstream PR supplies actual data for the shell and local steps for every admissible test and positive half-width. In that PR the remaining comparison for those actual data is equivalent to the exterior-zero cancellation with no extra existence hypothesis. The finite rational observations above provide a way to study a particular signed estimate independently of that equivalence. [Actual page-520 data, upstream PR #7934](https://github.com/mccorvie/riemann-masullo/pull/7934)

## Sampling the full and narrow Hecke resolvents

For a fixed character and strip width, the full and narrow shift-by-two resolvents agree on the Euler half-plane exactly when they agree at the even integers $2,4,6,\ldots$. The written proof also works on any tail of these samples. Both edges of the open strip count as exterior. For the rational compact detector, the full sample is a specific logarithmic derivative of zeta plus an explicit real-place series. Proving equality with the narrow sample using an independent calculation is the remaining requirement. [Even resolvent samples and the arithmetic formula](resolvent-sampling/EvenResolventSamples.md)

For rational zeta, at the real sample $s=2$ all possible exterior contributions have strictly negative real part. The real difference measures their total mass with weight comparable to $(1+\gamma^2)^{-1}$. Proving the matching lower bound for the weighted sum over the critical-line zeros would settle this instance. [Explicit scalar and finite-tolerance bound](resolvent-sampling/EvenResolventSamples.md)
