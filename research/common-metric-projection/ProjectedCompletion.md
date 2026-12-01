# Trace-norm cancellation with the genuine wide spectral projection

**Statement.** Fix the rational principal radial type, wide half-width $w=1/2$, Sobolev order $s\ge3$, and a nonempty finite set of rational primes with squarefree product $Q$. Let $P=P_{\Theta_w^\perp}$ be the genuine wide spectral projection on $H_w=L^2(e^{2w|t|}\langle t\rangle^sdt)$. Let $k\in C_c^\infty(\mathbb R)$ be a radial compact-test log kernel whose Mellin value at $1/2$ vanishes. Compact smooth radial kernels used below lift to compact Bruhat tests on the rational idele class group by the norm, with probability Haar measure on the angular component.

Use $C_k$ for convolution, $(\tau_u f)(t)=f(t+u)$, $\delta_Q=\varphi(Q)/Q$, and the compact smooth primitive
$$
 k_0(t)=e^{-t/2}\int_{-\infty}^t e^{v/2}k(v)\,dv,\qquad k=(\partial_t+1/2)k_0.
$$
For an integer $M>0$ divisible by $Q$, form the explicit trace-class operator
$$
 A_M=\left[\sum_{\substack{n\le M\$n,Q)=1}}n^{-1/2}\tau_{\log n}C_k
             -\delta_Q\sqrt M\,\tau_{\log M}C_{k_0}\right]P .
$$
The first term implements finite coprime completion. On a source $h=C_k Px$, the second implements the signed continuum return. This operator has a trace-norm limit $A_\infty$ whose range lies in the genuine wide theta closure. In particular, with $L_2=(\partial_t-1/2)(\partial_t-3/2)$,
$$
 \boxed{\quad
 \|P A_M\|_1
 \le C_s\prod_{\ell\mid Q}(1+\ell)
          M^{-1}\langle\log M\rangle^{s/2}\,\|C_{L_2 k}P\|_1 .
 \quad}
$$
This bounds the absolute value of its signed trace as well. For every $0<b\le w$, replace the leftmost $P$ by $P_{\Theta_b^\perp}J_{w,b}$, with $J_{w,b}:H_w\to H_b$ the contractive width inclusion. The same trace-norm bound holds. The trace itself in the display uses the endomorphism on the common wide space.

## Proof

**1. Nuclear inputs.** The pinned upstream compact-test theorem gives nuclearity of $C_g P$ for $g=k,k_0,L_2k$, and for the derivatives below. Since these operators have fixed input projection, translated products are trace class. Translation is strongly continuous on $H_w$, is locally bounded in operator norm, and becomes trace-norm continuous after right multiplication by a fixed trace-class operator. This follows by finite-rank approximation.

**2. Signed finite-stage difference.** With the signed periodic kernel $k_Q(x)=\tfrac12\sum_{d\mid Q}\mu(d)d\{x/d\}(1-\{x/d\})$ of the [source computation](SourceCompletion.md), for $Q\mid M,N$, $M<N$,
$$
 A_N-A_M
    =\int_{\log M}^{\log N}e^{-3u/2} k_Q(e^u)\,\tau_u C_{L_2k}P\,du .
$$
To verify it, apply the trapezoidal identity on the finite interval $[M,N]$ to $v\mapsto v^{-1/2}(\tau_{\log v}C_k P)x$. This is twice continuously differentiable as an $H_w$-valued function, by differentiating the compact smooth convolution kernel. Its second derivative is $v^{-5/2}(\tau_{\log v}C_{L_2 k}P)x$. The integral of the original function is the difference of the two boundary primitives $\sqrt v(\tau_{\log v}C_{k_0}P)x$. The two endpoint half-values cancel after the coprime inclusion-exclusion. The signed Peano integral is a Bochner integral in trace norm by Step 1.

The translation norm is at most $2^{s/4}e^{wu}\langle u\rangle^{s/2}$ for $u\ge0$. The integral from $\log M$ to $\infty$ therefore has the displayed uniform bound and yields a trace-norm limit. This argument uses finite intervals and directly defines the extension on spectral inputs, including those with noncompact support.

**3. The limiting range.** In the bilateral convention $K(z)=\int e^{zt}k(t)\,dt$, put $q=1/2+z$. For $|\Re z|<w$, Mellin evaluation and its fixed derivatives are continuous on $H_w$. The finite identity is
$$
 \mathcal M(A_M x)(z)=K(z)\mathcal M(Px)(z)
  \left[\sum_{\substack{n\le M\$n,Q)=1}}n^{-q}
            - \delta_Q\,\frac{M^{1-q}}{1-q}\right],
$$
since $K(z)=(1-q)\mathcal M k_0(z)$. For $0<\Re q<1$ the bracket tends to $L_Q(q)=\zeta(q)\prod_{\ell\mid Q}(1-\ell^{-q})$. For example apply the integral test with one derivative to $v^{-q}$ on every unit grid to obtain the analytically continued zeta partial-sum formula, then sum over divisors of $Q$. The remainder is locally uniform in this open strip. Hence the Mellin transform of $A_\infty x$ equals $K(z)L_Q(q)\mathcal M(Px)(z)$. This expression vanishes to at least the full multiplicity of each nontrivial zeta zero. All such zeros lie strictly between $\Re q=0$ and $1$, so there is no edge jet to check for this principal-type wide projection. The common-kernel theorem gives $A_\infty x\in\Theta_w$ for all $x$. Width inclusion maps this subspace into every $\Theta_b$. Applying either contractive output projection to the error in Step 2 proves the bound. This argument uses the classical open critical strip, with no assumption on horizontal locations inside it.

**4. Faster repair and arbitrary ceilings.** Put $c_Q=\prod_{\ell\mid Q}(1-\ell)/12$, $L_1=\partial_t-1/2$, and $L_4=\prod_{i=0}^3(\partial_t-i-1/2)$. For $Q\mid M$, subtract $c_Q M^{-3/2}\tau_{\log M}C_{L_1 k}P$ from $A_M$. Euler–Maclaurin through its fourth-derivative remainder on each divisor mesh gives a bound on the projected accelerated error
$$
 C_s \prod_{\ell\mid Q}(1+\ell^3) M^{-3}\langle\log M\rangle^{s/2}
       \|C_{L_4 k}P\|_1 .
$$
Indeed the third-derivative boundary difference can itself be written as a fourth-derivative integral on the same finite interval. Its kernel and the periodic Bernoulli kernel are bounded by constants times $d^3$ on the grid of step $d$. This gives the signed integral estimate as in Step 2. The added endpoint operator tends to zero in trace norm, so the limiting range is unchanged.

For a general integer $M$, use $A_M+a_Q(M)M^{-1/2}\tau_{\log M} C_k P$, $a_Q(M)=\sum_{d\mid Q}\mu(d)\{M/d\}$. The first $M^{-1}$ estimate still holds with a constant depending only on $s$ and the same prime factor. To obtain it, compare with a cofinal larger multiple $N$ of $Q$. The unaligned initial endpoint formula in the source computation costs $d\,|f_t'(M)|$ as well as its second-derivative integral; in the operator version the boundary derivative tends to zero at infinity and is bounded by the integral of $v^{-5/2}\|\tau_{\log v} C_{L_2k}P\|_1$. The four-derivative accelerated formula above is asserted at aligned ceilings.

## Relation to the open theorem

Here the outer summation completes a specific rational source over integers coprime to the chosen prime set. Both wide spectral projections are the genuine ones. The order of the completion, convolution, and projections is part of the theorem. Masullo's required comparison instead couples inherited cuts to an intrinsic $S$-local orbital trace with several physical gates. There is no identification of that operator with $P A_M$ in this calculation. In particular a new argument would be needed to place the two positive-order physical gates into the signed finite-interval difference in Step 2, while retaining their commutators. No bound on that remaining arithmetic trace has been inferred from the zero Mellin moments of $A_\infty$.

[Upstream compact-test projective-kernel theorem](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch10_TraceSpectral/Sec4b_ProjectedKernels.lean#L57) · [Upstream common-kernel theorem](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch10_TraceSpectral/Sec2.lean#L6600) · [Main-line comparison](https://github.com/mccorvie/riemann-masullo/issues/5571#issuecomment-7256043512)
