# Verification and scope of the December research run

The upstream comparison started at `ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594`. The fork started at `ff6de75ef5c9d21bd8a5eef78bfbaba1225520e0`, which contains the earlier M03 result. The mathematical scope is the rational principal type apart from the separately stated good-prime character calculation. The proof of the exterior-zero theorem in the upstream inventory remains open. [Upstream inventory](https://github.com/mccorvie/riemann-masullo/issues/7349) · [Seven target statements](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/Main.lean)

## Mathematical verification

- Independent derivations of the ordered physical trace estimate use translation of a bounded-variation spatial mask and a commutator estimate in the original wide metric. A sharp endpoint example can be large in the unprojected ambient norm while satisfying the projected bound.
- Direct Mellin evaluation and integration against the reflected rank-one vector give the same polar moment at each threshold. The real-place trace follows both from the hard cosine kernel and from the gamma term in the explicit formula. Normalized angular pushforward includes the factor $V_F/V_S$. The narrower physical taper $\epsilon=(1+\Lambda)^{-2}$ satisfies the printed $\epsilon\Lambda=o(1)$ requirement.
- The full complementary sum has an unconditional leading coefficient on interior power-law paths. The first-power calculation, the smooth rough-number expansion, the Mellin reflection and the Stieltjes measure offer distinct checks of its orientation. The Euler factor in the completed input kills each zero jet. A bound solely on that input cannot conclude that the wide and narrow traces on the original input agree.
- The ordinary-prime moment identity was reviewed for the order of limits, conjugate symmetry, multiple and boundary zeros, the prime-square mean, and the sign of the Euler derivative. The verified-height corollary uses the published Platt–Trudgian height, without extending that height.
- The upstream source audit distinguishes a trace-nuclearity proof that uses the older rectangular summability assertion (#7241) from the separate clustered proof. The contour lift used here constructs a trace-class operator directly. The printed narrow-strip comparison still needs the exterior-zero input. [Clustered argument](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch10_TraceSpectral/Sec3_TraceClass.lean#L1218) · [Page 520 dependency](https://github.com/mccorvie/riemann-masullo/pull/7930)

## Lean replay

Lean 4.36.0 checked `no_coprime_shell`, `sum_coprime_seam` and `two_scale_balance`. All three reported exactly `propext`, `Classical.choice` and `Quot.sound`. The isolated Canary process exited 0, receipt `9563bfb197fb4aeeb7e46542d5100d78`. Source SHA-256 `efe59f5cc5c26e9c6d462392f8440889a7fb3bbe3a6c7ce2f6475621c30b38ce`. These are the three standalone finite lemmas used in this package. [Lean source](CutoffReturn.lean)

## Numerical replay

| Independent computations | Result |
|---|---|
| Two-radius polar row and upper moment with primorial $2310$ | Both $+0.0496310134$, with zero seam. Replacing the sieve by $Q=2$ produces row $-0.0925275651$ and nonzero seam $0.2119521911$. Isolated Canary replay `db9c6f59d9c04189b3fdcfddaa005206`. |
| Cosine rectangle and sine integral | Absolute differences below $4\times10^{-16}$ at positive and negative dilation coordinates. |
| Direct coprime sum and prime-pair sum | Absolute difference below $6\times10^{-14}$ on the finite comparison. At $Y=50{,}000$, $y=0.2$, the physical first-power sum is $-824.813032$ and its asymptotic main term is $-835.957587$. |
| Periodized Buchstab derivative | At $\lambda=1/2$, the coefficient is $-0.402405773231$. Two meshes and the independent positive-density quadrature agree within $3\times10^{-12}$. |
| Gamma-averaged finite prime sum and Euler derivative | At $N=4$, $b=8$, the common value is $-0.002439409204447$. Absolute discrepancy below $2.1\times10^{-17}$ on both replays. The finite spectral example with a closer competing pole recovers the specified coefficient within $1.3\times10^{-26}$. |
| Complex good prime | At $p=2$, the quartic character and its conjugate gave opposite imaginary parts of magnitude $0.490129071734$. The nine signed diagonals per example were checked. The Gamma and character checks ran together in isolated Canary replay `c78addb26318446a9028f292ba07c1fe`. |

The five scalar checks and the complex-character check complement the written mathematical proofs. They do not exhaust an infinite test family. The full seven-target comparator and formalization of the analytic theorems are further work. [Trace checks](README.md) · [Gamma check](../prime-moments/check_abel_moments.py) · [Character check](../character-insertion/check_character.py)

## Research workers

All 38 Codex threads completed and returned a report on Argonaut Insula Canary in four groups of 16, 8, 6 and 8. All four controllers recorded successful completion for every turn with zero model reroutes or dispatch failures. The recorded turn context for every thread has model `gpt-6.2-astra` and reasoning effort `max`. The final audit rechecked every turn and every report, receipt `a7ef326d0d1e4541af708ada4d68b79d`. Three session researchers also worked on synthesis and independent review. Worker counts record execution. The reviewed statements and their proofs are in the linked research files.

| Assigned topic | Canary thread suffix |
|---|---|
| `same_test` | `8f0cbe7ab993` |
| `geometric_order` | `64ead41378a4` |
| `poles` | `ca5f6290a7c7` |
| `sharp_theta` | `bf352d645e72` |
| `abel` | `b3468b23745c` |
| `dipole` | `380935bd392c` |
| `shells` | `b7ec740acb87` |
| `archimedean` | `51bef29ea5f8` |
| `m02_moving_metric` | `9af7fa23df5d` |
| `m03_observer` | `9ff4ce24ae0e` |
| `hecke` | `9cc7fde7a3a4` |
| `numberfields` | `0c979f4c36f5` |
| `upstream_audit` | `65923d429e8b` |
| `circles` | `6468b4434a5e` |
| `M03_redteam` | `116fc7e17ed0` |
| `M02_redteam` | `d0b39c8fe6e4` |
| `spatial_variation` | `2d5aa9267215` |
| `commutator` | `61eeba480f05` |
| `polar_seam` | `3486cb2b2e00` |
| `positive_probe` | `24881ee1b57b` |
| `hecke_gauss` | `e9281efd1076` |
| `dependency_bridge` | `68af0e210fdb` |
| `arch_test` | `ce48b6222297` |
| `finite_witness` | `24cd4b03a035` |
| `tail_log_derivative` | `7cecf3953084` |
| `tail_sieve` | `4d12ab8dbfaa` |
| `narrow_recovery` | `494f0f6f3228` |
| `gamma_prime_bound` | `c89457a8e3c9` |
| `cross_audit` | `c104555a488d` |
| `heuristic_barrier` | `3b43cf8e182c` |
| `buchstab_referee` | `4ea4c7d2d151` |
| `higher_moments` | `32f671c9e4ca` |
| `buchstab_period` | `86b29ab4d0fe` |
| `cutoff_adaptation` | `e31cba4832c0` |
| `taper_referee` | `67eebd8182a0` |
| `higher_field_referee` | `4a50a5cea487` |
| `gamma_referee` | `2be8dd4d02db` |
| `signed_transfer` | `c8f0ceeaac05` |
