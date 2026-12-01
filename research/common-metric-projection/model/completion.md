# Coprime completion at one finite prime

The source-level experiment uses $\ell=2$, $B(y)=[4(y-1)(2-y)]^5$ on $1<y<2$ with zero extension, and $a=B'$. The even extension of $a$ has zero value and additive integral. The compact spline has three continuous derivatives, enough for the trapezoid expansion tested here. Write $f(y)=2[a(y)-2a(2y)]$ and $x=e^t$. At every stage the ordinary integer oracle sums $2[a(nx)-3a(2nx)+2a(4nx)]$ over *every* $n$ up to $2/x$. It checks its answer against the full coprime sum exactly before comparison with the truncated sum over odd $n\le M$. All spline values, primitives and sums use rational arithmetic. Square roots and the printed table use floating point.

At the recentered position $v=Mx=5/4$, the primitive $2[B(v)-B(2v)]$ is strictly positive. It is strictly negative at $v=3/4$. The removed signed return has size $\sqrt M$, with coefficient $(1-1/\ell)\int_0^v f/\sqrt v$. The first residual on this collar is $-(\ell-1)v^{3/2}f'(v)/(12M^{3/2})$, from the first Bernoulli correction in the difference of the two tail sums. The computation samples one fixed position and checks the sign change of the primitive. The weighted Hilbert norm estimate requires the argument for all positions in the main note.

With the managed offline uv command in the adjoining README, substitute `completion_calibration.py` for `wall_calibration.py`. The Insula run on 2026-12-01 returned exit 0 (request `183e2eb860da4d80b2fe456360c56242`).

| $M$ | Raw error divided by $\sqrt M$ | Corrected error | Corrected error times $M^{3/2}$ |
| ---: | ---: | ---: | ---: |
| 16 | 0.191577120 | −0.08269858046 | −5.292709150 |
| 32 | 0.207369152 | −0.02762022918 | −4.999795545 |
| 64 | 0.211041542 | −0.009681782494 | −4.957072637 |
| 128 | 0.211951308 | −0.003399278419 | −4.922680978 |
| 256 | 0.212176763 | −0.001200032323 | −4.915332394 |
| 512 | 0.212233020 | −0.0004241413988 | −4.913778840 |
| 1024 | 0.212247079 | −0.0001499443268 | −4.913375700 |
| Analytic limit | 0.212251765 | 0 | −4.913235302 |

The odd ceilings 127, 255, 511, and 1023 exercise the phase term in [the source completion](../SourceCompletion.md). For $M=1023$ the continuum-only error multiplied by $\sqrt M$ was $3.547135114$, compared with the predicted limit $3.537529418$. After removing the odd residue term, the pointwise error was $0.000300324707$. The full sum was again checked with exact rational arithmetic. The combined replay of both calibration scripts inside Insula returned exit 0, request `e278f5bf88f44c5da05b7309c0ddbf96`.
