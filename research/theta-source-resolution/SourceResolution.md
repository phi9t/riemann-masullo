# Resolving a divided rational theta column at finite source radius

The [Lean verification record](Verification.md) identifies the checked integral and projection estimates and the remaining steps in the full two-sided distance theorem.

Let $R$ be the logarithm of the largest permitted additive source radius. For a fixed zero of order $m$ we give a two-sided estimate for the distance of a divided theta column to the entire space of genuine rational theta columns with sources supported in $|x|\le e^R$. The estimate locates the transition up to $O(1/R)$ in strip width. It refines the integrated $\asymp(\log R)/R$ squared-distance estimate in the [earlier calculation](https://github.com/phi9t/riemann-masullo/blob/08d3cbf778f3d956863a1f5b5b9d28fe2e5d506f/research/common-metric-projection/MellinWall.md). With one common annular source cutoff, we also compute the order and sign of the difference of the global and local source projections on the same probe. A further consequence concerns the regularized projection on the actual wide spectral input. A [compact probe through both physical masks](GatedProbe.md) gives an unconditional application at a critical-line zero.

## The distance estimate

Fix a nontrivial zero $\rho=1/2+z_0$ of rational zeta, $p=\Re z_0\ge0$, of multiplicity $m$. Fix $s>1$. Use the log-coordinate norm with squared weight
$$
 W_{\beta,\nu}(t)=\langle t\rangle^s
 \begin{cases} e^{2\beta t},&t\ge0,\\ e^{-2\nu t},&t<0,\end{cases}
 \qquad \langle t\rangle=(1+t^2)^{1/2}.
$$
Write $\beta=p-d$, $0<d\le d_0$. Assume $\nu$ stays bounded, $p+\nu\ge c>0$, and $\beta+\nu\ge0$. When $p>0$, the symmetric manuscript metric is obtained by taking $\nu=\beta$, $d_0<p$. At an actual critical-line zero $p=0$, one may take a fixed $\nu>d_0$ and $\beta=-d$. This gives an unconditional application in an explicitly tilted metric.

Fix a squarefree positive integer $Q$, allowing $Q=1$. For an even complex smooth annular function $a$ of integral zero, put
$$
 g(t)=\theta_a(t)=e^{t/2}\sum_{\substack{n\ne0\\(n,Q)=1}}a(ne^t).
$$
Let $V_R$ be the closure in this norm of all such columns with outer source radius at most $e^R$, with the same fixed $Q$. The closure and distance use the same $(\beta,\nu)$. Choose a fixed seed with $\mathcal M g(z)=\int e^{zt}g(t)\,dt$ vanishing to order exactly $m$ at $z_0$, and form $f$ by dividing this Mellin transform by $(z-z_0)^m$ and normalizing its value at $z_0$ to one.

**Theorem.** For $R$ sufficiently large and $4\le dR$, uniformly in the indicated widths,
$$
 \operatorname{dist}_{W_{\beta,\nu}}(f,V_R)^2
 \asymp
 \left(1+\frac{e^{2dR} R^{1-s}}{(dR)^{2m-1}}\right)^{-1}.                 \tag{1}
$$
Constants may depend on the fixed zero, finite prime set, seed, $s,d_0,c$, and the bound on $\nu$. In the transition region write
$$
 2dR=(s-1)\log R+(2m-1)\log\log R+\lambda,\qquad
 |\lambda|=o(\log R).
$$
Then (1) is comparable to $1/(1+e^\lambda)$. Thus the distance stays bounded below on the smaller-$d$ side and tends to zero for $\lambda\to+\infty$. The statement specifies two-sided bounds, without identifying a limiting profile or its leading constant.

### Arithmetic input and the divided source

For the seed above, unfolding for $\Re(1/2+z)>1$ and continuation give
$$
 \mathcal M g(z)=2\zeta(1/2+z)\prod_{\ell\mid Q}(1-\ell^{-1/2-z})\int_0^\infty a(x)x^{z-1/2}\,dx .
$$
The column vanishes above the upper log radius of $a$. Finite Möbius inversion expresses the coprime sum as a finite combination of dilates of the unrestricted sum. Poisson summation on each dilate gives faster than exponential decay, also after any fixed number of log derivatives, as $t\to-\infty$, since both $a(0)$ and $\int a$ vanish. This proves continuation of the left side and the moment annihilations used below. The finite Euler factors are nonzero at every nontrivial zero. For a seed with a nonzero Mellin factor at $\rho$, take an annular bump of sufficiently short log support and subtract half its dilation $x\mapsto a_0(x/2)$. The multiplier is $1-2^{\rho-1}\ne0$, and a short support prevents phase cancellation in the original bump.

Set $h_m(u)=u_+^{m-1}/(m-1)!$ on $u>0$, zero on $u<0$ (for $m=1$, the Heaviside function). Up to a nonzero scalar,
$f=(e^{-z_0u}h_m)*g$. Above the upper support of $g$, its tilted value is a polynomial whose coefficients are the first $m$ vanishing moments of $g$, so $f$ vanishes there too. At the negative end it has faster than exponential decay. After scaling the seed we may and do arrange
$$
 (\partial_t+z_0)^m f=g,\qquad \int e^{z_0t} f(t)\,dt=1 .
$$
These identities also fix the sign for odd $m$ in the bilateral transform convention.

### Lower bound from the full multiplicity

Use the truncated complex linear functional
$$
 L_R(v)=\int_{-\infty}^{R}e^{z_0t}(1-t/R)^{m-1}v(t)\,dt .
$$
Every eligible column is zero above $R$ and its first $m$ Mellin moments vanish at $z_0$. Hence $L_R$ vanishes on $V_R$. Since $f$ has fixed upper support and all its moments exist, $L_R(f)=1+O_f(R^{-1})$. The dual norm of the truncated functional satisfies
$$
 \|L_R\|^2\ \lesssim\ 1+B,\qquad
 B=e^{2dR}R^{1-s}(dR)^{-(2m-1)} .                                      \tag{2}
$$
On the negative wing use $p+\nu\ge c$. On $[0,1/d]$ use $s>1$. On $[1/d,R/2]$ substitute $v=dt$ and use
$\int_1^A e^{2v}v^{-s}\,dv\lesssim_s 1+e^{2A}A^{-s}$ for $A\ge1$, by splitting at $A/2$. The bound on this middle interval is $O(1+R^{1-s}e^{dR}/(dR))=O(1+B)$, since $e^{-u}u^{2m-2}$ is bounded. On $[R/2,R]$ put $x=R-t$. The integral is bounded by
$$
 C e^{2dR}R^{-s-2m+2}\int_0^\infty e^{-2dx}x^{2m-2}\,dx=C_m B
$$
with the constant also depending on $s$. Duality proves the lower half of (1). The polynomial in $L_R$ uses all $m$ vanishing Mellin derivatives of the undivided columns, counting the value as derivative zero.

### Upper bound from a genuine finite source

Let $r_0\ge0$ bound the seed's upper log radius. Put $U=R-r_0$, $L=1/d$. For large $R$ under $dR\ge4$ we have $U-L\ge R/2$. Choose a fixed smooth step from 1 to 0 and use it to taper $h_m$ across $[U-L,U]$. Call the result $q$. Thus $q=h_m$ through $U-L$ and $q=0$ above $U$. In distributions,
$$
 q^{(m)}=\delta_0+E,\quad
 \operatorname{supp}E\subset[U-L,U],\quad
 \|E\|_\infty\le C_m R^{m-1}d^m .                                      \tag{3}
$$
This follows from the product rule and $dR\ge4$. Each differentiated taper costs $O(d)$.

The trial $v=(e^{-z_0u}q)*g$ is a genuine column. Its additive source is the integral from 0 to $U$ of $e^{-z_0u}q(u)e^{-u/2}a(e^{-u}x)\,du$. Every integrand is even and has zero integral. The integrated source is smooth and annular for each finite $R$, with outer radius $\le e^R$. Moving the distributional derivatives in $g=(\partial+z_0)^m f$ onto the compactly supported kernel gives the exact error $v-f=(e^{-z_0u}E)*f$.

The square root of $W_{\beta,\nu}$ is submultiplicative up to $2^{s/4}$. For the exponential part use the maximum of the two linear forms $\beta t,-\nu t$, using $\beta+\nu\ge0$. The weighted $L^1$ norm of $f$ is uniformly bounded by its support and decay. Weighted Young's inequality, (3), and $e^{-d u}\le e^{1+d_0 r_0}e^{-dR}$ on the transition interval give
$$
 \|v-f\|_{W_{\beta,\nu}}
 \lesssim R^{m-1}d^m e^{-dR}R^{s/2}L^{1/2}
 =B^{-1/2}.
$$
The zero trial separately gives a uniform bound. Squaring the smaller bound proves (1).

## A signed comparison for the same local and global source aperture

Take a fixed nonempty set of finite primes of product $Q$. At each of these places use the unit-shell indicator $\mathbf1_{\mathbb Z_\ell^\times}$; at complementary finite places the global test uses $\mathbf1_{\mathbb Z_\ell}$. Give angular variables probability Haar measure. Fix the real additive source class to be smooth, even, supported in $e^{-R}\le |x|\le e^R$, and of integral zero. Its value at zero then vanishes as well. In the rational principal radial chart the two periodizations of a source $a$ are
$$
 h^{\rm loc}_a(t)=2 e^{t/2}a(e^t),\qquad
 h^{\rm glob}_a(t)=e^{t/2}\sum_{\substack{n\ne0\\(n,Q)=1}}a(ne^t).
$$
Indeed the only $S$-units that are units at every finite place in $S$ are $\pm1$. For the global sum, integrality at the other places restricts to integers and the unit shells impose coprimality. Both projections below act in the **same** $L^2(W_{\beta,\nu}\,dt)$. Denote the orthogonal projections onto the closed spans of these columns by $Q^{\rm loc}_R,Q^{\rm glob}_R$. They concern source spaces before applying spatial and Fourier observation masks.

Choose the seed in (1) so its additive Mellin transform has a double zero at $1$ and a zero at $0$. This is achieved by applying $(I-D_2)(I-D_2/2)^2$ to a short even annular bump, where $D_2a(x)=a(x/2)$. Its multiplier $(1-2^u)(1-2^{u-1})^2$ is nonzero at $u=\rho$. Thus the resulting divided probe $f$ has zero Mellin moments at $z=\pm1/2$, including after the simple zeta pole consumes one seed zero at $u=1$.

**Corollary.** In the full range of (1), the signed quadratic form of the two source projections satisfies
$$
 \big\langle f,(Q^{\rm loc}_R-Q^{\rm glob}_R)f\big\rangle_{W_{\beta,\nu}}
 \asymp (1+B)^{-1}>0,\qquad
 B=e^{2dR}R^{1-s}(dR)^{-(2m-1)}.                                      \tag{4}
$$
The order applies to this particular probe; it makes no positivity assertion about the operator on all inputs.

To see this, truncate $f$ smoothly below $-R+1$, with zero values below $-R$. Its upper support is fixed. For each $A>0$ the change in weighted norm and in both polar moments is $O_A(e^{-AR})$, uniformly in the widths, by the negative-wing decay. Restore the two moments exactly by subtracting multiples of two fixed compact smooth bumps with invertible moment matrix (two distinct translates of a nonnegative bump suffice). The coefficients are $O_A(e^{-AR})$. Call the result $h_R$. It lies in the local source range since
$$
 a_R(x)=\tfrac12|x|^{-1/2}h_R(\log |x|)\quad(x\ne0),\qquad a_R(0)=0
$$
is an even smooth annular source and $\int_{\mathbb R}a_R=\int e^{t/2}h_R(t)\,dt=0$. Thus the local squared distance is $O_A(e^{-AR})$ for every $A$. For the global space, the lower bound in (1) remains valid after imposing the inner source cutoff. Its upper-bound trial uses only outward dilations $u\ge0$ of one fixed seed, so its inner additive radius is bounded away from zero independently of $R$. It meets the same inner cutoff for all large $R$. The squared global distance is consequently comparable to $(1+B)^{-1}$. This quantity is at least a constant times $e^{-2d_0R}$, so it dominates the local error uniformly. Subtracting the two squared distances gives precisely the signed scalar (4).

**Unconditional bound in the symmetric manuscript metric.** Now take an actual critical-line zero $z_0=i\gamma$ and the same pole-free, unit-moment probe. Allow every symmetric half-width $0\le b\le1/2$, so $\beta=\nu=b$. This includes the endpoint $b=0$. For every $A>0$ the same common-aperture projections satisfy
$$
 \big\langle f,(Q^{\rm loc}_R-Q^{\rm glob}_R)f\big\rangle_{W_{b,b}}
 \ge \frac{\Gamma(s/2)}{\sqrt\pi\,\Gamma((s-1)/2)}
       -O_{A,f,s}(e^{-AR}),                                           \tag{5}
$$
uniformly in $b$. At $s=3$ the first term is exactly $1/2$, for the stated normalization $\mathcal M f(i\gamma)=1$. Indeed the full Mellin row annihilates every global trial and has squared dual norm $\int e^{-2b|t|}\langle t\rangle^{-s}\,dt\le\int \langle t\rangle^{-s}\,dt$. Cauchy–Schwarz and the beta integral give the explicit constant. The local trial $h_R$ above has error smaller than every $e^{-AR}$ throughout this compact width range, including at $b=0$. Equation (5) follows by subtracting the squared distances. It tests a specific source-space term even at a known line zero. Any comparison that removes this term before applying the orbital operators must account for its contribution.

[Upstream semilocal theta definition](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch02_AdelicTheta/Sec3.lean) · [Local and global radial source normalizations](https://github.com/phi9t/riemann-masullo/blob/08d3cbf778f3d956863a1f5b5b9d28fe2e5d506f/research/common-metric-projection/SourceCompletion.md)

## Consequence for the regularized projection in the symmetric wide space

For this statement take $Q=1$, $0<p<w=1/2$ and the symmetric weights above with $b=\beta=\nu$. Let $\Theta_b$ be the full radial global theta closure. Work in the fixed Hilbert space $E_w=\Theta_w^\perp$, with wide orthogonal projection $P_w$ and inclusion $J_b:E_w\to H_b$. Let $O_b$ project onto $\{x\in E_w:J_bx\in\Theta_b\}$. For any closed subspace of $V_R$ spanned by eligible columns let $Q_{b,R}$ be its $H_b$-orthogonal projection, $D=(I-Q_{b,R})J_b$, and $F=\epsilon(D^*D+\epsilon I)^{-1}$. Define the wide Riesz row $r$ by $\langle r,x\rangle_w=\mathcal M x(z_0)$, with inner products linear in the second variable. It belongs to $E_w$.

For each $q_0>0$ there are constants $C_0,c_0>0$ such that for $\epsilon=R^{-q_0}$, large $R$, and
$$
 4\le dR,\qquad
 2dR\le(s-1+q_0)\log R+(2m-1)\log\log R-C_0,
$$
one has the signed bound $\langle r,(O_b-F)r\rangle_w\ge c_0$, uniformly over the finite source spaces. Here $R$ is log radius, so the regularizer is a power of log radius.

Indeed the full wide row of $(1-t/R)^{m-1}e^{z_0t}$ differs from $r$ in norm by $O(1/R)$; the part above $R$ has norm $O(e^{-c'R})$ for some $c'>0$, since $p<w$. The truncated row kills the finite span, so (2), self-adjointness and $\|DF\|\le\sqrt\epsilon/2$ give
$$
 \|F r\|_w\lesssim R^{-1}+e^{-c'R}+\sqrt{\epsilon(1+B)} .
$$
For the stated range $\epsilon B\lesssim e^{-C_0}+o(1)$: the function $e^{2u}/u^{2m-1}$ takes its maximum on a closed interval at an endpoint, and the upper endpoint is comparable to $\log R$. For every fixed $b<p$, the upper bound of (1) puts $f$ in $\Theta_b$; also $(I-P_w)f\in\Theta_w$ maps into $\Theta_b$. Thus $v=P_w f$ is fixed, lies in the range of every $O_b$ here, and $\langle r,v\rangle_w=1$. Hence $\langle r,O_b r\rangle_w=\|O_b r\|^2\ge\|v\|^{-2}$. Choosing $C_0$ large proves the claim. If a compact convolution with Mellin multiplier $\Phi$ and $\Phi(z_0)\ne0$ is inserted to the left, applying the same Mellin row after the actual output projection $P_w$ multiplies the signed scalar by $\Phi(z_0)$. This follows directly from Mellin convolution and $r\in E_w$.

The matching upper estimate in (1) is for $f$ and the full family of finite global sources. The signed corollary on wide spectral inputs is one-sided. A symmetric application with $p>0$ describes the consequences of an exterior zero if one exists. To reach the missing comparison on p. 514 one still needs the spatial and Fourier observation masks in their printed order and control of the full signed orbital trace. The constants above depend on one selected site. There is no sum over zeta zeros in this argument. [Upstream problem](https://github.com/mccorvie/riemann-masullo/issues/7353) · [Earlier divided-source construction](https://github.com/mccorvie/riemann-masullo/issues/5571#issuecomment-7256594628)

Burnol established multiplicity-sensitive lower bounds for the classical Nyman–Beurling approximation problem. The target, allowed sources, and moving norm in (1) are specified above. The contribution claimed here is the matching bound for this particular divided-column problem relative to the earlier Masullo note. [Burnol, *Advances in Mathematics* (2002)](https://arxiv.org/abs/math/0103058)

## Numerical replay

Run the adjacent [check_resolution.py](check_resolution.py) with `uv run check_resolution.py`. The script uses a smooth compact seed, the prime set consisting of 2, and the first critical-line zero. It computes a coprime theta sum directly over odd integers, compares its first Mellin derivative against the derivative of the Euler product, and evaluates the tapered additive source and the boundary-error convolution separately at seven log positions. On the finer grid their largest absolute difference was $1.58\times10^{-9}$ with a signal of $1.68$. The two polar moment residuals were at most $2.94\times10^{-11}$. The last three diagnostics check the rescaled endpoint integral at multiplicities 1, 2 and 3. The higher-multiplicity diagnostics concern that explicit integral. They do not presuppose a multiple zero of zeta. These are floating-point checks; (1), (4), and (5) follow from the estimates above.
