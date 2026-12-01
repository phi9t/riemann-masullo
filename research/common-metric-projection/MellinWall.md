# How much of an omitted Mellin moment can a finite theta source recover?

Research note on Masullo §12.3 and (12.5.1.4), pp. 514 and 520. Upstream revision [ac4d0ae](https://github.com/mccorvie/riemann-masullo/commit/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594), December 1, 2026.

For an unconditional completion of actual finite-prime source columns, including the signed return and the wide-norm rate, see [SourceCompletion.md](SourceCompletion.md).

## Result

In the rational principal radial type, the outer radius of a genuine compact source limits how quickly a regularized finite-theta correction can resolve a zero as the strip width passes its real part. Write the outer **additive** radius as $X=e^R$. Fix $s\ge3$, the wide half-width $w=1/2$, and one nonzero admissible radial compact-test convolution on the wide spectral input space. If a zero has offset $p\in(0,w)$, then on a fixed interval $I$ containing $p$ in its interior the correction satisfies, for large $R$,
$$
 \int_I \|T(F_{b,R}-O_b)\|_1\,db
 \ \ge c\,\min\!\left\{d_0,\frac{\log(1+R)+\log(1/\varepsilon_R)}{R}\right\}.
$$
Here $\varepsilon_R\to0$, and the finite columns can be chosen arbitrarily subject to the source ceiling and the genuine polar-free theta conditions below. The constants may depend on the zero, interval and test. No separation or uniformity over zero heights is asserted.

Consequently, taking $\varepsilon_R=X^{-\kappa}$ for fixed $\kappa>0$ makes recovery on every compact interior interval equivalent to classical RH for $\zeta$ in this common-wide-space construction. The proof also gives a matching integrated **squared distance** of order $\log R/R$ for one explicit divided-theta probe when the entire outer-support-limited source family is allowed. These are different estimates on different inputs.

## Spaces and observables

Use $W_b(t)=e^{2b|t|}\langle t\rangle^s$, $\langle t\rangle=(1+t^2)^{1/2}$, and $H_b=L^2(W_b\,dt)$. In the rational principal radial component, let $\Theta_b$ be the full weighted polar-free global theta closure. Write $E_w=\Theta_w^\perp$, $P_w$ for the orthogonal projection onto $E_w$, and $J_b:E_w\to H_b$ for inclusion. Every wide theta limit maps into the corresponding narrow theta closure. Define
$$
 \mathcal K_b=\{x\in E_w:J_bx\in\Theta_b\},\qquad O_b=P_{\mathcal K_b}.
$$
As $b$ increases, these closed subspaces decrease in the one space $E_w$.

For the finite source at radius $X$, take any finite collection of smooth even annular functions $a$ on the additive real line, supported in $|x|\le X$, of integral zero. Their rational radial columns are
$$
 \theta_a(t)=e^{t/2}\sum_{n\ne0}a(ne^t).
$$
They vanish for $t>R$, have rapid decay at the other end by Poisson summation, and lie in every $\Theta_b$. Let $Q_{b,R}$ be the $H_b$-orthogonal projection onto their span. Put
$$
 D_{b,R}=(I-Q_{b,R})J_b,\qquad
 F_{b,R}=\varepsilon_R(D_{b,R}^*D_{b,R}+\varepsilon_R I)^{-1}
 \quad\text{on }E_w .
$$
The domain remains $E_w$ as $R$ changes. The lower estimate also holds for the closure of any family of genuine columns obeying this ceiling. Assume the width-dependent fields are measurable. For common finite columns this follows from their weighted Gram matrices after discarding linear dependencies. The full projections $O_b$ are measurable by monotonicity and separability.

Use $T=C_\varphi|_{E_w}:E_w\to H_w$ for a genuine compact-test convolution with nonzero radial log profile. The upstream projective-kernel theorem gives nuclearity of $C_\varphi P_w$. Its restriction is injective on this radial sector: $H_w$ embeds into unweighted $L^2(dt)$, where convolution by a nonzero compact smooth log kernel has an entire Fourier multiplier nonzero almost everywhere. For example, choose a nonzero smooth bump $\psi$ supported inside $(0,\log 2)$ and profile $\psi''-\psi/4$, which vanishes near the identity and has zero Mellin moments at $\pm1/2$. A radial function supported away from norm one lifts along the idele-class norm and the compact norm-one factor only changes the Haar normalization. The same proof works for another trace-class $T$ under the explicit visibility condition $\|T O_{p-}r\|>0$ below. An additional output projection would change the observable and needs its own visibility check.

[Upstream common-kernel theorem](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch10_TraceSpectral/Sec2.lean#L6600) · [Nuclearity on the input projection](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch10_TraceSpectral/Sec4b_ProjectedKernels.lean#L57) · [Finite common-metric correction](https://github.com/mccorvie/riemann-masullo/issues/5571#issuecomment-7256359473)

## A truncated moment bounds the finite regularizer

Suppose $\zeta(1/2+z_0)=0$, $z_0=p+i\gamma$, $0<p<w$. Write $\ell(x)=\int e^{z_0t}x(t)\,dt$, and let $r\in E_w$ represent this continuous linear functional. The wide theta space is in its kernel. At finite radius all columns vanish above $R$ and have zero full moment, so even the truncated functional $\ell_{\le R}$ annihilates the entire finite span. For $x\in E_w$ and $d=p-b\ge0$, Cauchy–Schwarz in the two literal metrics gives
$$
 |\ell(x)|\le K_R(d)\|D_{b,R}x\|_b+a_R\|x\|_w ,
 \quad K_R(d)^2=\int_{-\infty}^R e^{2pt}W_b^{-1}\,dt,\quad
 a_R^2=\int_R^\infty e^{2pt}W_w^{-1}\,dt .
$$
The second term is $O(e^{-(w-p)R})$ in norm. The negative wing in $K_R^2$ stays bounded when $b$ is near $p>0$. On the positive wing one integrates $e^{2dt}\langle t\rangle^{-s}$.

The regularizer is a self-adjoint contraction. Functional calculus on the positive operator $D^*D$ gives
$\|DF\|\le\sup_{\lambda\ge0}\sqrt\lambda\,\varepsilon/(\lambda+\varepsilon)=\sqrt\varepsilon/2$.
Apply the moment bound to $Fy$, take the supremum over unit $y$, and use self-adjointness. This proves the pointwise estimate
$$
                  \|F_{b,R} r\|\le \tfrac12 \sqrt{\varepsilon_R}\,K_R(d)+a_R. \tag{1}
$$

Fix $0<c_1<(s-1)/2$, $0<c_2<1/2$. On the collar
$$
 0\le d\le [c_1\log(1+R)+c_2\log(1/\varepsilon_R)]/R
$$
one has $e^{dt}\le(1+t)^{c_1}\varepsilon_R^{-c_2}$ for $0\le t\le R$, by concavity of $\log(1+t)$. Since $2c_1-s<-1$, this bounds the right side of (1) by $O(\varepsilon_R^{1/2-c_2}+a_R)$, uniformly for $b$ sufficiently close to $p$ from below. This uniform bound requires no information about the conditioning of any finite basis.

## Why the limiting projection sees the same moment

Let $m$ be the multiplicity at $z_0$. Choose one annular even polar-free seed whose source Mellin value there is nonzero. This is possible since the Mellin functional at $1/2+z_0$ is independent of integration on annular bumps. Its theta transform $G(z)=\int e^{zt}\theta_a(t)\,dt$ has order exactly $m$ at $z_0$, by Mellin unfolding and continuation. The polar-free hypotheses remove the zero-frequency and zero-position terms in Poisson summation. The following divided-theta construction and its compact-source approximants are due to the upstream discussion.

Take $f$ with transform $G(z)/(z-z_0)^m$, normalized so $\ell(f)=1$. Explicitly it is the convolution of $\theta_a$ with $(-1)^m 1_{u\ge0}u^{m-1}e^{-z_0u}/(m-1)!$, up to normalization. After tilting by $e^{z_0t}$, the convolution above the upper support of the seed is a polynomial of degree at most $m-1$ whose coefficients are the first $m$ vanishing moments. It is identically zero there. The lower tail is rapidly decreasing, so $f\in H_w$.

For every fixed $b<p$, the translated-theta integral for $f$ converges absolutely in $H_b$: translation by $u\ge0$ costs at most $C_s e^{bu}\langle u\rangle^{s/2}$. Truncating the integral gives an actual compact annular polar-free source, since $\theta_a(t-u)$ is the theta column of $x\mapsto e^{-u/2}a(e^{-u}x)$. Hence $J_b f\in\Theta_b$, where here inclusion acts on the full wide space. Now $v=P_w f$ belongs to every $\mathcal K_b$ below $p$, and $\ell(v)=1$. The projection $O_{p-}$ onto their intersection is the strong limit as $b\uparrow p$. From $\ell(v)=1$ it follows that $O_{p-}r\ne0$. Injectivity of the chosen $T$ gives $m_T=\|T O_{p-}r\|>0$.

Choose $d_0>0$ with $[p-d_0,p]\subset I$ so that $\|TO_b r\|\ge m_T/2$ there for $b<p$. By (1), for all sufficiently large $R$, $\|T F_{b,R} r\|\le m_T/4$ throughout the part of this interval inside the collar. Thus
$$
 \|T(F_{b,R}-O_b)\|_1\ \ge\
 \|T(F_{b,R}-O_b)r\|/\|r\|\ \ge\ m_T/(4\|r\|).
$$
Integration over the collar proves the stated inequality. All projection and resolvent norms in this argument are on the fixed wide input space. The endpoint $b=p$ has measure zero.

[Divided-theta trials, fixed-width fits and edge losses](https://github.com/mccorvie/riemann-masullo/issues/5571#issuecomment-7256594628) · [Earlier two-weight moment costs](https://github.com/mccorvie/riemann-masullo/issues/5571#issuecomment-7249929896)

## Consequence for a prescribed schedule

Fix a single test $T$ as above and fix any $\kappa>0$. For any family of finite global columns satisfying the outer ceiling and the preceding measurability assumptions, put $\varepsilon_R=e^{-\kappa R}=X^{-\kappa}$. The following statements are equivalent in the principal rational common-metric construction:

1. Every nontrivial zero of the Riemann zeta function has real part $1/2$.
2. The width-integrated trace-norm error above tends to zero on every compact interval in $(0,1/2)$.

Indeed, if RH fails, the functional equation supplies a right-hand zero $\rho=1/2+p+i\gamma$, $0<p<1/2$. The lower bound prevents convergence on an interval around $p$. More precisely, for **every** fixed $0<p-b<\kappa/2$ we have $\sqrt{\varepsilon_R}K_R(p-b)\to0$, since $K_R\lesssim e^{(p-b)R}$. The missing lower bound on the limiting error is strictly positive near $p$.

In the other direction assume RH. In the principal radial component all zero moments admitted in the wide strip are already interior moments of every positive narrower strip, with their full multiplicities. The upstream common-kernel theorem then gives $\mathcal K_b=0$: a wide vector whose image is in $\Theta_b$ kills every wide moment and belongs to $\Theta_w$. Write $D_b=P_{\Theta_b^\perp}J_b$, $A_b=D_b^*D_b$. Finite columns lie in $\Theta_b$, so $D_{b,R}^*D_{b,R}\ge A_b$ and
$$
 0\le F_{b,R}\le\varepsilon_R(A_b+\varepsilon_R I)^{-1}\longrightarrow 0
 \quad\text{strongly}.
$$
Domination of quadratic forms gives strong convergence of $F_{b,R}$ (positive contractions). Self-adjointness and finite-rank approximation of $T$ give $\|TF_{b,R}\|_1\to0$. Domination by $\|T\|_1$ gives the integral limit. This direction allows every $\varepsilon_R\to0$ and requires no density assumption on the finite dictionaries. The equivalence diagnoses the strength of the requested fast schedule. It supplies no estimate on the signed arithmetic comparison.

## Matching squared distance for one genuine probe

Write $V_{b,R}$ for the closure of **all** genuine annular theta columns with outer radius at most $e^R$. For the explicit $f$ above and any sufficiently small fixed $d_0>0$,
$$
 \int_{p-d_0}^{p}\operatorname{dist}_{H_b}(f,V_{b,R})^2\,db
      \asymp \frac{\log R}{R}.
$$
For large $R$, both $f$ and every trial vanish above $R$; their moment difference is one. Thus their distance is at least $1/K_R(d)$. For $dR\le c_1\log(1+R)$, the bound on $K_R$ above with $c_2=0$ is uniform. This proves the lower bound. The argument for closed spans uses the continuous truncated functional.

For the upper bound on the same family, truncate the divided-theta convolution to $0\le u\le R/2$. Its new additive source is smooth, even and polar-free. Its outer radius is bounded by the seed radius times $e^{R/2}$, hence is at most $e^R$ eventually. The $H_b$ error is bounded by
$$
 C\int_{R/2}^\infty (1+u)^{m-1+s/2}e^{-du}\,du
 \le C' d^{-m-s/2}e^{-dR/4}\qquad (0<d\le d_0\le1).
$$
For $d\ge B\log R/R$, a sufficiently large fixed $B$ makes this $O(R^{-1})$; use the zero trial and $\|f\|_b\le\|f\|_w$ on the remaining collar. This establishes the stated order. The unprojected input $f$ here has compact upper support. Subtracting its wide theta component to make $P_w f$ can lose that property. The upper bound is specific to the displayed input and the full source family.

## A literal one-prime test of the transfer to the local construction

Consider the intrinsic rational $S$-unit theta periodization at $S=\{\infty,\ell\}$, for one rational prime $\ell$. The total norm on the local group is $|x_\infty||x_\ell|_\ell$. Every $S$-unit has total norm one. Thus a product source supported in $|x_\infty|\le X,\ |x_\ell|_\ell\le M$ has periodization supported at total log norm $t\le\log X+\log M$. The same statement holds for finitely many finite places with the product of the $M_v$.

Use the actual source $a\otimes b_\ell$, where $b_\ell=1_{\mathbb Z_\ell^\times}-\ell\,1_{\ell\mathbb Z_\ell^\times}$. It vanishes at the origin and has additive integral zero. Take $a$ even, smooth, annular, and of additive integral zero. In the radial section $(e^t,1)$, only the units $\pm1,\pm\ell$ survive the finite shell. The half-twisted local theta column and its Mellin moment are exactly
$$
 h(t)=2e^{t/2}\,[a(e^t)-\ell a(\ell e^t)],\qquad
 \int e^{zt}h(t)\,dt=2 A(s_0)(1-\ell^{1-s_0}),\quad s_0=\tfrac12+z ,
$$
where $A(s_0)=\int_0^\infty a(x)x^{s_0-1}dx$. Constants correspond to unit counting in the sum and Lebesgue log measure. The even/unit-invariant source makes angular averaging immaterial with probability Haar measure.

One can kill both ordinary polar moments and keep a given zeta zero visible. Starting with a nonnegative smooth annular bump $a_0$, take
$a=(I-D_2)(I-\tfrac12 D_2)a_0$ on the positive ray and extend evenly, with $D_2a_0(x)=a_0(x/2)$. Then
$$
 A(s_0)=A_0(s_0)(1-2^{s_0})(1-2^{s_0-1}).
$$
It vanishes at $s_0=0,1$. At any fixed nontrivial zero $0<\Re s_0<1$ all three displayed shell/dilation factors are nonzero. A narrow log support for $a_0$ keeps the phases in its Mellin integral in one open semicircle, so $A_0(s_0)\ne0$. This supplies an unconditional example using a known critical-line zero. In contrast, the rational *global* theta of this archimedean seed with unramified finite data has Mellin transform $2A(s_0)\zeta(s_0)$ by unfolding. Including the local unit-shell difference at $\ell$ in the *global* adelic seed multiplies that Euler product by $(1-\ell^{-s_0})(1-\ell^{1-s_0})$ and still preserves the zeta zero. The distinction comes from which rational numbers are summed.

In particular, if a narrow local source projection $Q$ contains this fixed column $h$, its truncated moment row $r_{b,\le R}$ satisfies
$$
 \|Q r_{b,\le R}\|_b\ \ge\ |\ell(h)|/\|h\|_b>0
$$
as soon as the ceiling contains the support of $h$. This lower bound is uniform for $b$ in a fixed compact interval. For global columns the corresponding projection of the truncated row is exactly zero. For the intrinsic family it contributes an extra term $|\ell_{\le R}(QJ_bx)|$ in the proof of (1). This example locates a specific arithmetic term that a signed local-to-global calculation must keep. Extra finite gates or an actual orbital trace can change or cancel it; deciding that requires the gates in their printed order. We have proved a claim about a genuine source column and its span, not computed that trace.

[Semilocal theta sum](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch02_AdelicTheta/Sec3.lean#L432) · [Semilocal Mellin unfolding](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch03_IdelicZeta/Sec3.lean#L2877) · [Prior support-controlled semilocal lifting](https://github.com/mccorvie/riemann-masullo/issues/7354#issuecomment-7233517861) · [Updated comparison discussion and review path](https://github.com/mccorvie/riemann-masullo/issues/5571#issuecomment-7256043512) · [Hardy's critical-line zeros](https://fr.wikisource.org/wiki/Page:Comptes_rendus_hebdomadaires_des_s%C3%A9ances_de_l%E2%80%99Acad%C3%A9mie_des_sciences,_tome_158,_1914.djvu/1014)

## What remains on the main line

The quantitative wall estimate concerns approximation of the inherited omitted projection on a fixed wide input space. The matched direct fit concerns one divided source. The one-prime calculation shows that even a common ceiling and both zero polar moments do not identify the two ranges. The outstanding physical problem is to evaluate or bound the **signed** contribution of the local truncated-moment term together with the actual source gates, wall returns and orbital correction. The main-line declaration is unchanged in this branch.

[Open theorem at the reviewed revision](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch12_TraceGeometric/Sec5.lean#L98) · [Maintainer's inventory](https://github.com/mccorvie/riemann-masullo/issues/7349)
