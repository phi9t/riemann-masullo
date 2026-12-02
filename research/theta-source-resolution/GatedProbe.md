# A source projection discrepancy that survives both physical masks

The [Lean verification record](Verification.md) gives the checked order-three theorem, its precise source spaces, and the remaining obligations for the physical masks.

At polynomial order $s=3$, one fixed compact rational probe gives a positive signed matrix element of the difference of the local and global **source** projections. It persists with the spatial and reflected frequency masks in their physical order and with a growing finite prime set. This is a test of a proposed identification of source ranges in Masullo §12.3. It leaves the remaining columns, signs and polar corrections of the orbital trace to be compared.

Work in the principal radial log chart with $H_0=L^2(\langle t\rangle^s\,dt)$, zero exponential half-width and fixed $s>1$. For a finite set $S$ of rational primes, let $Q$ be their product. Let $Q_R^{\rm loc},Q_R^{\rm glob}$ be the orthogonal projections associated with the *same* additive source annulus $e^{-R}\le |x|\le e^R$ and unit shell at every prime of $S$. They act in $H_0$. The local column of an even annular real-place source $a$ of integral zero is $2e^{t/2}a(e^t)$; its global column sums $e^{t/2}a(ne^t)$ over nonzero integers coprime to $Q$. Here and below the source is allowed complex values. The angular measure is normalized to mass one. [Source definitions and unfolding](SourceResolution.md)

Fix a known critical-line zero $1/2+i\gamma$. Choose two compact smooth log kernels $h,k$ with Mellin values one at $i\gamma$ and zero at $\pm1/2$. They can each be supported in $(0,\tfrac12\log2)$. For example take $(\partial_t^2-1/4)(e^{-i\gamma t}\psi(t))$ for a nonnegative, nonzero smooth bump $\psi$ there and divide by its nonzero Mellin value. Set $x=C_k h$. Then $x$ has the same three prescribed values and compact support in $(0,\log2)$. Write $\Delta_R=Q_R^{\rm loc}-Q_R^{\rm glob}$, with its dependence on $S$ understood.

For every $R$ sufficiently large to contain the real source of $x$,
$$
 \langle x,\Delta_R x\rangle_0\ \ge\ c_s,\qquad
 c_s=\frac{\Gamma(s/2)}{\sqrt{\pi}\,\Gamma((s-1)/2)}.                 \tag{1}
$$
The threshold for $R$ is independent of $S$. In fact $x$ itself is the local column of $\tfrac12|u|^{-1/2}x(\log|u|)$, with zero integral by its upper polar moment. Each global trial has vanishing Mellin value at $i\gamma$ by its zeta factor. In $H_0$ that functional has squared norm $1/c_s$. Therefore the squared distance of $x$ from the global source range is at least $c_s$, whereas its local distance is zero. For symmetric half-width $0\le b\le1/2$ the squared norm of the row can only decrease, so the same ungated bound holds throughout that interval in the corresponding metric.

## Physical observation of this fixed input

Let $U_S$ be the flat unitary reflected Tate multiplier, $g_T$ the reflected frequency mask, and $r_T$ the spatial mask. Use
$$
 x_T=M_{r_T} C_k U_S^*M_{g_T}U_S h .
$$
The frequency mask takes values in $[0,1]$, has total variation at most one, and equals one on $[-T/2+1,\infty)$. The spatial mask has modulus at most one and equals one on $[-T+1,T-1]$. These include the two physical radius laws in the fixed rational chart. [Physical order and cutoffs](https://github.com/phi9t/riemann-masullo/blob/dc9f990df14aacafc950d6a66a8285ba8bad1229/research/prime-insertion/WeightedProjection.md)

**Theorem.** Fix $a>1$, $N>0$. If $S\subseteq\{\ell\text{ prime}:\ell\le Y\}$, $Y\ge2$, $T\ge(1+Y)^a$, then
$$
 \|x_T-x\|_0\le C_{a,N,h,k,s}(1+T)^{-N}.
$$
Consequently for every $R$ as in (1),
$$
 \Re\langle x,\Delta_R x_T\rangle_0\ \ge\ c_s-C_{a,N,h,k,s}(1+T)^{-N}.   \tag{2}
$$
The same lower bound, with a possibly larger constant, holds for $\langle x_T,\Delta_R x_T\rangle_0$. In particular $c_3=1/2$ with the indicated unit Mellin normalization. All three cutoffs $R,T,Y$ may grow. The columns $h,k,x$ are independent of them and the mask bounds are uniform in the two taper laws.

**Proof.** Write $J=\lceil s/2\rceil$. The symbol $m_S$ of $U_S^*$ has modulus one on the Fourier line. For each fixed nonnegative integer $j$, it and its inverse satisfy
$$
 |\partial_\xi^j m_S^{\pm1}(\xi)|
 \le C_j(1+Y)^j(1+\log(2+|\xi|))^j .                                  \tag{3}
$$
Indeed the $j$th log derivative of either finite factor is bounded for $j\ge1$ by $C_j(\log\ell)^j/\sqrt\ell$ from its geometric expansion. There are at most $Y$ such primes and $(\log\ell)^j/\sqrt\ell$ is bounded at fixed $j$. The Archimedean phase is the ratio of the two conjugate gamma factors at real part $1/4$ times $\pi^{-i\xi}$; Stirling's formula and its fixed derivatives give the indicated logarithmic bound. The product rule gives (3). [Explicit multiplier and derivative estimate](https://github.com/phi9t/riemann-masullo/blob/dc9f990df14aacafc950d6a66a8285ba8bad1229/research/prime-insertion/WeightedProjection.md)

For $u=U_S h$ and integers $L\ge0$, $j=0,1$, Fourier inversion and integration by parts up to $L$ times give
$$
 |\partial_t^j u(t)|\le C_{h,L}(1+Y)^L\langle t\rangle^{-L}.
$$
Here all Fourier derivatives of $(i\xi)^j\widehat h$ decay rapidly and absorb the logarithms in (3). Take $v=(g_T-1)u$. For $0\le j\le J$, $L>J+1$, and large $T$, the $L^1$ norm and total variation of $t^jv$ are at most
$$
 C_{h,L,s}(1+Y)^L(1+T)^{J+1-L}.
$$
For the absolutely continuous pieces integrate the bounds for $u,u'$ on $t\le-T/2+1$. The variation measure of $g_T$ has total mass at most one there, and hence costs only the supremum of $|t^ju(t)|$ on that half-line. This argument includes sharp masks. The Fourier transform of $t^jv$ is bounded by this last display times $C/\langle\xi\rangle$, by its $L^1$ bound and integration by parts against its variation measure. Leibniz, (3) and Plancherel now give
$$
 \|U_S^* v\|_0
 \le C_{h,L,s}(1+Y)^{L+J}(1+T)^{J+1-L}.
$$
Indeed the functions $(1+\log(2+|\xi|))^J/\langle\xi\rangle$ are square integrable, and the moments of orders $0$ through $J$ dominate the required weighted norm. Since $a>1$, taking $L$ sufficiently large in terms of $a,N,J$ makes the last bound $O((1+T)^{-N})$. The bounded interval of small $T$ is absorbed in the constant.

Convolution by $k$ is bounded on $H_0$ by weighted Young's inequality. Multiplication by $r_T$ is contractive there, and $r_T x=x$ for sufficiently large $T$ by compact support. This proves the norm estimate in the stated order. The projection norms are at most one, so inserting $x_T-x$ on either side of the quadratic form has the stated error.

Equation (2) is the real part of the trace of a rank-one observation, with input vector $x_T$ and row $x$. A complete orbital trace adds contributions from the other directions and the polar corrections. This lower bound locates one signed term which survives the two masks; it does not determine the sign of that sum. The gate estimate uses zero exponential half-width with positive polynomial order. A corresponding positive-half-width gate estimate would require additional exponential control. [Upstream comparison problem](https://github.com/mccorvie/riemann-masullo/issues/7353)

The [numerical replay](check_resolution.py) applies the explicit gamma and Euler multipliers with sharp masks at polynomial order 3. On periodic boxes of lengths 192 and 256 with common mesh $1/2048$, it measures the weighted norm of $x_T-x$. Adding the primes 2, 3, 5 in succession at $T=12,30,64$ gave $1.28\\times10^{-3}$ at the first aperture and less than $7\\times10^{-11}$ at the last two on both boxes. Near the numerical floor the errors need not decrease monotonically. This calculation checks the gate action on the probe; the projection bound follows from (1) and the analytic estimate.
