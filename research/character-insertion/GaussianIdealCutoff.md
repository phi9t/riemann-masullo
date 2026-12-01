# A sharp ideal-norm cutoff over the Gaussian rationals

The direct ideal-counting analogue of the rational arithmetic return already fails before the spectral projection for the principal component of $F=\mathbb Q(i)$. We give a fixed compact-input example on the common aperture $T=\log M$. The lost estimate is the ambient error into a slightly weaker exponential weight. This example does not decide convergence after a spectral projection.

Let $a_n$ count integral ideals of norm $n$, $A(x)=\sum_{n\le x}a_n$, and $\kappa=\pi/4$. Every nonzero Gaussian ideal has four generators of the same norm. Thus $4A(x)+1$ counts lattice points in the closed disk of radius $\sqrt x$. The classical circle-problem omega theorem in particular gives $A(x)-\kappa x\ne O(x^{1/8})$. [Soundararajan, *Omega results for the divisor and circle problems*](https://arxiv.org/abs/math/0302010)

Set $u=1/8$ and define
$$
 R_M(u)=\sum_{n\le M}a_n n^{-u}-\kappa M^{1-u}/(1-u).
$$
This quantity is unbounded. Indeed if it were bounded for all large real $M$, partial summation applied to the weighted partial sum $S(x)=\sum_{n\le x}a_n n^{-u}$ would give
$$
 A(x)=x^u S(x)-u\int_1^x S(t)t^{u-1}dt
     =\kappa x+O(x^u).
$$
This contradicts the circle-problem estimate.

On the radial log line choose fixed nonzero nonnegative $f,k_0\in C_c^\infty((1,2))$, let $k=(\partial+1/2)k_0$, and let $B_M$ be the sharp convolution with translations weighted by $a_n/\sqrt n$ and continuum subtraction $-\kappa\sqrt M\,\tau_{\log M}C_{k_0}$. At $z=u-1/2=-3/8$ the Mellin evaluation of $B_M f$ is exactly $(1-u)\widehat k_0(z)\widehat f(z)R_M(u)$. Its prefactor is nonzero. The corresponding completed convolution $B_\infty$ replaces $R_M$ by $\zeta_F(u)$. Its multiplier is entire after the factor $1-u$ removes the principal pole. The smoothing transform decays to arbitrary polynomial order on fixed vertical strips, so the completed output has finite norm in each fixed exponential weight by contour shifting.

The two physical masks preserve the obstruction. Write $Z=M_rB_M U^*M_\gamma U$ with $U$ the unitary inverse complex Tate ratio and no finite prime inserted. For the principal angular type this multiplier is a constant phase and a fixed exponential in $z$ times $\Gamma_{\mathbb C}(1/2-z)/\Gamma_{\mathbb C}(1/2+z)$, with $\Gamma_{\mathbb C}(s)=2(2\pi)^{-s}\Gamma(s)$. It is holomorphic with polynomial vertical growth on $-C\le\Re z\le0$ for every fixed $C$. Mellin inversion for $f$ gives $Uf(t)=O_{C,f}(e^{Ct})$ at negative $t$. Since $\gamma=1$ on $t\ge-T/2+1$, its removal costs $O_{C,f}(e^{-CT/2})$ in the flat norm. The flat norm of $B_M$ is $O(\sqrt M)$ by $A(x)\ll x$ and the triangle inequality. After spatial truncation the full wide weight costs at most $e^{T/2}\langle T\rangle^{s/2}$. The unmasked $B_M f$ has support in $[2-\log M,4]$, where $r=1$ for large $T=\log M$. Together these facts give $Zf=B_M f+O_{K,f,k_0}(M^{-K})$ in the full wide norm for any fixed $K$. [Tate factors](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch03_IdelicZeta/Sec3b.lean) · [Rational comparison being tested](https://github.com/phi9t/riemann-masullo/blob/ff6de75ef5c9d21bd8a5eef78bfbaba1225520e0/research/global-wide-return/WideReturn.md)

Finally point evaluation of the Mellin transform at $z=-3/8$ is bounded on $H_{7/16}=L^2(e^{(7/8)|t|}\langle t\rangle^sdt)$ by Cauchy–Schwarz. The unbounded evaluations proved above therefore yield
$$
 \limsup_{M\to\infty}\|(Z-B_\infty)f\|_{H_{7/16}}=\infty.
$$
Any general-field proof that passes through this preprojection estimate needs a different arithmetic cutoff or a different way to use the projection. The example uses only the principal character of this fixed field.
