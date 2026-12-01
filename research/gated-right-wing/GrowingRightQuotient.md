# Growing-prime arithmetic completion on the genuine right spectral quotient

Partial result for Masullo §12.3, p. 514, and Theorem 12.5.1.1, pp. 519–520 (#7353, #5571). This is a written analytic proof, not a proof of exterior-zero cancellation. In particular, its smoothing law is an auxiliary **arithmetic** ceiling, not the manuscript's spatial or Fourier radius law.

Reviewed main: ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594. The useful earlier ingredients are the common-kernel theorem in Ch10 Sec2, nuclearity of compact-test convolution on the spectral projection in Sec4b_ProjectedKernels, and the dense-adjoint-flag resolvent argument in the discussion of #5571 (comment 7263455562 and PR #7862, reviewed head c0813463290217348d97f613dea703550cad3a03). We give the resolvent argument in this particular quotient below rather than assuming a new spectral stability theorem.

## Result

Write $H=L^2(e^{|t|}\langle t\rangle^sdt)$, $s\ge3$, in the rational principal radial type, and use $\tau_u f(t)=f(t+u)$. Let $P_+$ be the orthogonal projection onto the closed span $E_+$ of the wide Riesz rows for the nontrivial zeta zeros $\rho=1/2+z$ with $\Re z\ge0$, including their full multiplicity. All such sites have $|\Re z|<1/2$. The orthogonal model of the quotient by the common kernel of just these evaluations is $E_+$. The ambient wide theta complement contains $E_+$.

Fix a compactly supported Gevrey kernel $k_0$ of order $r>1$, let $k=(\partial+1/2)k_0$, and write $C_g f(t)=\int g(v)f(t-v)dv$. Thus $k$ has vanishing upper polar Mellin moment. Optionally impose the lower polar moment as well by taking $k_0=(\partial-1/2)g$ for another compact Gevrey $g$; one may choose all kernels supported strictly on one side of zero. Let $k_L(t)=k(t-L)$ and $k_{0,L}(t)=k_0(t-L)$.

For $Y$ large and any squarefree $Q$ with prime divisors at most $Y$, set $d_Q=\prod_{p\mid Q}(1-1/p)$. Fix $\eta\ge0$ smooth of integral one supported in $(0,1)$, and $\chi(x)=\int_x^\infty\eta(v)dv$. Define on the ambient wide space the bounded finite operator
$$
 B_{M,Q,L}=\sum_{(n,Q)=1} n^{-1/2}\chi(\log(n/M))\,\tau_{\log n} C_{k_L}
       -d_Q\sqrt M\int_0^1\eta(v)e^{v/2}\tau_{\log M+v}C_{k_{0,L}}\,dv.
$$
The sum is finite, and the integral is in the strong operator sense (or after smoothing, operator-norm sense). Its right-quotient operator is $B^+_{M,Q,L}=P_+B_{M,Q,L}|_{E_+}$. Equivalently use the induced translation group on $E_+$. Each finite quotient operator is trace class by the compact-test nuclearity theorem.

There are constants $D_0,c>0$ such that, uniformly over these prime sets, $|L|\le C\log Y$, and $M\ge \exp(D_0\sqrt Y)$,
$$
 \boxed{\ \|B^+_{M,Q,L}\|_1
   \ \ll \ \exp(-c\sqrt Y/\log Y).\ }
$$
The constant $D_0$ can be enlarged, and all constants depend on $s,k_0,\eta,C$, not on $Q,M,L,Y$. No RH or zero-density saving is assumed. This replaces the factor $\prod_{p\mid Q}(1+p)$ in the earlier whole-wide-space estimate by control on the actual right-half spectral **quotient**, at a log ceiling of order $\sqrt Y$. It also bounds the signed trace after any bounded quotient observations whose norm product is $\exp(o(\sqrt Y/\log Y))$.

The corresponding assertion on the left-jet quotient uses reflection, with the reflected arithmetic completion (not the same one-sided sum). The result is not a bound for the same unreflected operator on the entire wide space.

## 1. Scalar shifted Mellin estimate

Let $W(a)=\int_0^1\eta(v)e^{av}dv$ and $L_Q(q)=\zeta(q)\prod_{p\mid Q}(1-p^{-q})$. Define
$$
 H_M(q)=\sum_{(n,Q)=1}n^{-q}\chi(\log(n/M))
        -d_Q M^{1-q}W(1-q)/(1-q).
$$
Work away from $q=1$. The Mellin inversion of the smoothed step on any line $\Re a=A>0$ is the integral with kernel $W(a)e^{-ax}/a$. Indeed this is the average of the usual step inversion; alternatively differentiate in $x$, use Fourier inversion for the compact smooth density, and fix the integration constant at $+\infty$. Absolute convergence follows from rapid vertical decay of $W$ on bounded real strips.

Put $g=\log Y$, $\delta=1/g$, $q=1/2-\delta-it$, and $\sigma=1/2-2\delta$. For $Y$ sufficiently large, $\sigma\ge1/4$. Start the series on $\Re a=2$, where the sum is absolutely convergent. Move to $\Re a=-\delta$. The simple poles crossed are $a=0$ and $a=1-q$, with respective residues $L_Q(q)$ and the subtracted term in $H_M$. Thus
$$
 H_M(q)-L_Q(q)
  ={1\over2\pi i}\int_{\Re a=-\delta}
        M^a\,{W(a)\over a}\,L_Q(q+a)\, da. \tag{1}
$$
For a fixed $Y,Q,q$ the horizontal sides vanish, by rapid decay of the smoothing and polynomial vertical growth of zeta on bounded strips. The pole at 1 is not on either integration line. The classical elementary Chebyshev upper bound for the prime counting function gives, by partial summation uniformly for $1/4\le\sigma\le1/2$,
$$
 \sum_{p\le Y}p^{-\sigma}\ll Y^{1-\sigma}/\log Y.
$$
For instance split at $\sqrt Y$, then integrate $\pi(x)\ll x/\log x$ on the upper part. On the shifted line $Y^{1-\sigma}=e^2\sqrt Y$; the Euler product is bounded by the exponential of that prime sum. Zeta has polynomial vertical growth uniformly for $1/4\le\Re q\le1/2$ (the usual continuation by summation with a first derivative suffices). Combining these bounds with the rapidly decreasing $W$, and $|a|\ge\delta$, gives fixed $A,C_0,C_1$ such that
$$
 |H_M(1/2-\delta-it)-L_Q(1/2-\delta-it)|
 \le C_1\delta^{-1}(2+|t|)^A
      \exp(C_0\sqrt Y/g)M^{-\delta}. \tag{2}
$$
For each fixed $Q$, the same contour argument on compact subregions of $0<\Re q<1$, choosing a fixed shifted line at a smaller positive real part, gives locally uniform convergence $H_M\to L_Q$, including each fixed derivative by Cauchy's formula.

## 2. Resolvent on the right quotient, without an inverse Gram constant

The wide Mellin functionals $\ell_{z,j}(f)=\int t^j e^{zt} f(t)dt$ are continuous for $|\Re z|<1/2$. Their common kernel for the selected right sites is invariant under every $\tau_u$; hence $V_u=P_+\tau_u|_{E_+}$ is a strongly continuous group and $P_+\tau_u=V_uP_+$. The ambient group bound $\|\tau_u\|\le e^{B|u|}$ holds with $B=1/2+s/4$, by the Lipschitz bound on $\log\sqrt{e^{|t|}\langle t\rangle^s}$. The same bound holds on $E_+$. The adjoint group has dense finite invariant flags obtained by ordering sites and increasing derivative order at each site. Independence of any finite set of distinct exponential-polynomial rows follows directly from exponential-polynomial independence on the line; the orthonormal flag basis is obtained by Gram–Schmidt. Its diagonal entries for $V_u^*$ are $e^{-\bar z u}$ with multiplicity.

Let $G$ be the generator of $V$. For $c=\lambda+it$, $\lambda>B$, set $R_c=(c-G)^{-1}$. From the group bound (or the shifted Laplace integral), for $v\in D(G)$, $|\Re\langle Gv,v\rangle|\le B\|v\|^2$. Testing $v=R_c x$ yields
$$
 \Re R_c\ge(\lambda-B)R_c^*R_c,\qquad \|R_c\|\le(\lambda-B)^{-1}.
$$
Choose $\lambda\ge2B+1$. For $a=x+it$, $0<x\le\lambda$, let $D=I-(\lambda-x)R_c$. Expansion of $D^*D$ and the last inequality show $D^*D\le I$. On each finite adjoint flag $D^*$ is triangular with diagonal conjugate to $(a+z)/(c+z)$. Its least singular value is at least the modulus of its determinant, since it is a contraction. Each ratio $|c+z|/|a+z|$ is at least one. The finite products are bounded by the convergent infinite product over the selected sites, with multiplicities; the usual local zeta-zero count $O(\log(2+|t|))$ per unit ordinate interval implies convergence (distant terms have logarithm $O(|t+\Im z|^{-2})$). Thus $D^*$ is bounded below on the dense flag union, has closed range, and is surjective since it maps every finite flag onto itself. Inverting $D$ gives
$$
 \|R_{x+it}\|\le(\lambda-B)^{-1}
      \prod_z\left|{\lambda+it+z\over x+it+z}\right|.
$$
For $\delta\le x\le\lambda$, the factors with $|t+\Im z|\le1$ have logarithm at most $\log(C/\delta)$, while the summed distant logarithms are $O(\log(2+|t|))$ by the same unit count. In particular,
$$
 \|R_{x+it}\|\le C(2+|t|)^{C(1+\log(1/\delta))}. \tag{3}
$$
There are no spectral singularities in this open right half-plane, even though the quotient group need not be normal.

For a fixed real $\lambda_0>B$, the same accretivity inequality and the triangular diagonal trace of the positive bounded operator $\Re R_{\lambda_0}$ give
$$
 \|R_{\lambda_0}\|_2^2
 \le(\lambda_0-B)^{-1}\sum_z
       {\lambda_0+\Re z\over|\lambda_0+z|^2}<\infty.
$$
Indeed finite diagonal sums of the positive operator are bounded by this convergent sum and hence define a trace-class positive operator. This proves that $R_{\lambda_0}$ is Hilbert–Schmidt and $R_{\lambda_0}^2$ is trace class. All these constants are independent of the finite prime set.

## 3. Trace-ideal contour for the actual quotient completion

Set $\Omega(a)=\int e^{-av} k(v)dv$; then $\Omega(a)=(a+1/2)\Omega_0(a)$ for the primitive $k_0$. Write $C^+_k=\int k(v)V_{-v}dv$, the genuine quotient convolution. For $u$ larger than the upper endpoint of the kernel support, the group Laplace integral and Fourier inversion on $\Re a=\lambda$ give the operator identity
$$
 V_u C^+_{k_L}
 ={1\over2\pi i}\int_{\Re a=\lambda} e^{au-aL}\Omega(a)
      (\lambda_0-a)^2 R_a R_{\lambda_0}^2\,da. \tag{4}
$$
To check (4), first invert with $R_a$ using the Laplace integral of $V_u$ on the positive half-line, convolved with the compact test; Fubini holds on that right line. The resolvent identity
$(\lambda_0-a)^2R_aR_{\lambda_0}^2=R_a-R_{\lambda_0}-(\lambda_0-a)R_{\lambda_0}^2$
changes the integral only by terms proportional to the kernel or its first derivative at $u-L$, which vanish beyond support. The factored integral is trace-norm convergent, since $\|R_aR_{\lambda_0}^2\|_1\le\|R_a\|\|R_{\lambda_0}\|_2^2$. Compact Gevrey regularity gives $|\Omega(x+it)|\le C e^{-c_1|t|^{1/r}}$ uniformly on $0\le x\le\lambda$ by repeated integration by parts and optimization. By (3) we can shift (4) to $\Re a=\delta$; horizontal sides vanish in trace norm. The same identity holds with $k_0$.

Apply (4) to the difference $B^+_{N,Q,L}-B^+_{M,Q,L}$, $N\ge M$, where $\log M$ is beyond both translated kernel supports. The weights of the two sums agree for $n\le M$, so every contributing dilation is beyond support. The continuum correction uses the same contour with $\Omega_0$; the identity $a+1/2=1-q$ puts it into exactly the scalar $H$ above. Consequently
$$
 B^+_{N,Q,L}-B^+_{M,Q,L}
 ={1\over2\pi i}\int_{\Re a=\delta}
 e^{-aL}\Omega(a)(\lambda_0-a)^2
 [H_N(1/2-a)-H_M(1/2-a)] R_aR_{\lambda_0}^2\,da . \tag{5}
$$
This is an identity in the trace ideal, not a diagonal-only estimate. The $L_Q$ terms cancel in the difference. By (2) the scalar bracket is at most $2C_1\delta^{-1}(2+|t|)^A\exp(C_0\sqrt Y/g)M^{-\delta}$.

The integral of the remaining polynomial times the Gevrey tail costs at most $\exp(O((1+\log g)\log(2+\log g)))$. For example substitute $v=c_1 t^{1/r}$ on $t\ge1$ and bound the resulting gamma integral by Stirling; the exponent in (3) is $O(1+\log g)$. Also $e^{-\delta L}\le e^C$ under the stated translation range. Absorbing the polynomial and $\delta^{-1}$ factors, (5) proves
$$
 \|B^+_{N,Q,L}-B^+_{M,Q,L}\|_1
 \le \exp(C_0\sqrt Y/g+o(\sqrt Y/g)) M^{-1/g}
 \qquad (N\ge M).
$$
For each fixed $Y,Q,L$, the explicit integral bound before the asymptotic gives a trace-norm Cauchy family as $M\to\infty$. To identify its limit, the Mellin action on the finite flags is multiplication (with derivatives on jets) by $K_L(z)H_M(1/2+z)$, where $K_L(z)=\int e^{zv}k_L(v)dv$. This follows from the exact finite translation and primitive formulas and extends to every fixed derivative. Locally uniform convergence in Step 1 gives the limiting multiplier $K_L(z)L_Q(1/2+z)$. It vanishes to the full order at every selected zero. Hence the adjoint of the trace-norm limit kills all rows, which span densely by definition of $E_+$; the limit is zero. Let $N\to\infty$ in the last estimate and take $D_0>C_0+1$. This proves the claimed rate.

## 4. Scope

This result isolates and removes a large-prime arithmetic-completion obstruction at the physically relevant logarithmic scale, on the correct one-sided spectral quotient. Unlike an absolute Möbius-divisor bound, it uses the Euler product on a positive Mellin line and the actual nonnormal group resolvent. Unlike a trace computed only from eigenvalues, it gives a trace-ideal bound and tolerates bounded quotient observations.

It does **not** identify the manuscript's two physical gates with quotient observations. The ambient spatial gate can send theta or left-wing components back into the right quotient; the reflected Fourier gate is a flat-space operator and its lift to the exponential Sobolev metric is not automatically bounded. The separate [gate ledger](GateLedger.md) makes those remaining terms explicit. In particular a norm loss of order $\exp(c\sqrt Y)$ from lifting a wide aperture cannot be absorbed by this estimate. No inference of the M25 signed bound or RH is made.

Sources: [common kernel](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch10_TraceSpectral/Sec2.lean#L6600), [nuclearity](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch10_TraceSpectral/Sec4b_ProjectedKernels.lean#L57), [resolvent product and outward comparison discussion](https://github.com/mccorvie/riemann-masullo/issues/5571#issuecomment-7263455562), [PR #7862](https://github.com/mccorvie/riemann-masullo/pull/7862).

## 5. Quantitative robustness to shrinking arithmetic smoothing

The proof also permits the arithmetic smoothing width to vary with the prime set. For $0<h\le1$, replace $\eta(v)$ by $\eta_h(v)=h^{-1}\eta(v/h)$, supported on $(0,h)$, and $\chi(x)$ by $\chi(x/h)$. Then $W_h(a)=W(ha)$, including in the continuum return. On the shifted line of (1), for every fixed $J$ the bound $|W_h(-\delta+iu)|\le C_J(1+h|u|)^{-J}$ is uniform in $h,\delta\le1$. Using $(2+|t+u|)^A\le (2+|t|)^A(2+|u|)^A$, $|-\delta+iu|\ge\delta$, and changing variables $v=hu$, the integral in (2) costs at most an additional factor $h^{-A-1}$. Everything in the quotient resolvent and compact Gevrey convolution estimate is unchanged. Hence, with a fixed $a_0=A+1$,
$$
 \|B^+_{M,Q,L,h}\|_1
 \le h^{-a_0}\exp(C_0\sqrt Y/\log Y+o(\sqrt Y/\log Y))M^{-1/\log Y}.
$$
For each fixed $Y,h$, take the cofinal limit $N\to\infty$ with $h$ fixed as in Step 3. In particular polynomially thin log ceilings are permitted, as are $h\ge\exp(-C_h\sqrt Y/\log Y)$ on increasing $D_0$ by more than $a_0 C_h$. This is a useful scale constraint, not a bound for the sharply truncated arithmetic sum. The actual physical radius-law taper can have exponentially smaller log thickness on the outward path; its identification with this auxiliary arithmetic smoothing is not supplied.
