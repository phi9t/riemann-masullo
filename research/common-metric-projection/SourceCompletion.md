# An explicit return term for rational finite-prime source completion

This calculation gives a positive comparison between a genuine finite-prime source and its global theta lift. It operates before taking orthogonal projections or orbital traces. At the wide endpoint $b=1/2$, subtracting one explicit translated profile gives a sharp error of order $M^{-1}(\log M)^{s/2}$. Correcting its first derivative reduces the error to $O(M^{-3}(\log M)^{s/2})$.

## From local units to the global theta sum

Fix a nonempty finite set $P$ of rational finite primes and $Q=\prod_{\ell\in P}\ell$. Use the even, unit-invariant radial type. Take a real-place smooth annular source and compact unit-invariant finite-place factors supported on finitely many nonzero shells. Use $1_{\mathbb Z_p}$ at the complementary finite places. Write $h(t)$ for the half-twisted $S$-unit periodization at $S=\{\infty\}\cup P$, in the section with real coordinate $e^t$ and finite coordinates one. These assumptions give $h\in C_c^\infty(\mathbb R)$. Impose the polar condition $\int e^{t/2}h(t)\,dt=0$. The two-shell construction in the [companion note](MellinWall.md) satisfies this condition and the opposite polar condition as well.

Each nonzero rational number integral outside $P$ has a unique expression $un$, with $u\in\mathbb Z[1/Q]^\times$ and $n$ a positive integer prime to $Q$. Multiplication by $n$ preserves all finite $P$-shells. Grouping the actual global theta sum by this decomposition gives
$$
 G(t)=\sum_{(n,Q)=1}n^{-1/2}h(t+\log n).
$$
The sum is locally finite in $t$. The constituent at $n=1$ is precisely the selected local column. Denote by $G_M$ the terms with $n\le M$, and take $M\in Q\mathbb N$. Set $\delta_Q=\varphi(Q)/Q$ and
$$
 P_h(y)=\int_{-\infty}^y e^{v/2}h(v)\,dv,\qquad
 B_M(t)=\delta_Q e^{-t/2}P_h(t+\log M).
$$
The polar condition makes $P_h$ compactly supported. The return $B_M$ is supported in a bounded interval translated to $-\log M$; it disappears on any fixed bounded window as $M$ increases. Its norm in the full weighted space grows.

## Quantitative comparison in the wide metric

For $0\le b\le1/2$, let $H_b=L^2(e^{2b|t|}\langle t\rangle^sdt)$; fix $s\ge3$. Put $c_Q=\prod_{\ell\mid Q}(1-\ell)/12$, and
$$
 D_M(t)=M^{-3/2}(h'-h/2)(t+\log M).
$$
Then for $M\to\infty$ through multiples of $Q$,
$$
 \|G_M-B_M-G\|_{H_b}
     \le C_{h,s}\prod_{\ell\mid Q}(1+\ell)
                M^{b-3/2}(1+\log M)^{s/2},
 \qquad
 \|G_M-B_M-c_QD_M-G\|_{H_b}
     \le C'_{h,s}\prod_{\ell\mid Q}(1+\ell^3)
                M^{b-7/2}(1+\log M)^{s/2}.
$$
The constants are uniform in $b\in[0,1/2]$ and depend on the support and smooth norms of $h$. A varying prime set can change $h$ as well as the displayed prime factors.

**Proof.** Define $f_t(u)=u^{-1/2}h(t+\log u)$ for $u>0$. The full continuum integral $\int_0^\infty f_t=0$ by the polar condition, while $\delta_Q\int_0^M f_t=B_M(t)$. Therefore
$$
 G-(G_M-B_M)=\sum_{\substack{n>M\$n,Q)=1}} f_t(n)-\delta_Q\int_M^\infty f_t .
$$
Use $1_{(n,Q)=1}=\sum_{d\mid(n,Q)}\mu(d)$. The trapezoidal estimate on the grid of spacing $d\mid Q$, with its left endpoint $M$ on the grid, is
$$
 \sum_{k>M/d}f_t(dk)
 =d^{-1}\int_M^\infty f_t-\tfrac12 f_t(M)
         +O\!\left(d\int_M^\infty |f_t''(u)|\,du\right).
$$
The half-endpoint terms cancel exactly since $\sum_{d\mid Q}\mu(d)=0$. The integral terms sum with density $\delta_Q$. At the next order the same right-tail Euler–Maclaurin formula has term $-d f_t'(M)/12$ and error bounded by a constant times $d^3(|f_t'''(M)|+\int_M^\infty|f_t^{(4)}|)$; the point derivative at $M$ is itself bounded by the displayed fourth-derivative integral. Thus the first uncanceled term of $G_M-B_M-G$ is $c_Q f_t'(M)=c_QD_M(t)$.

For $Y=e^{-t}$, write $f_t(u)=Y^{-1/2}g(u/Y)$, $g(v)=v^{-1/2}h(\log v)$. Thus $\int|f_t^{(j)}|=Y^{1/2-j}\|g^{(j)}\|_1$. All tail remainders vanish unless $t\le\sup\operatorname{supp} h-\log M$. The second- and fourth-derivative remainders are consequently bounded pointwise by constants times $e^{3t/2}$ and $e^{7t/2}$ on that half-line. Squaring and integrating against $W_b$ proves the two inequalities. Möbius summation gives the factors $\sum_{d\mid Q}d^j=\prod_{\ell\mid Q}(1+\ell^j)$ for $j=1,3$.

**Sharpness and sign.** For fixed $Q,b,s$ and $h\ne0$, change variables to $y=t+\log M$ in the explicitly translated term and use the higher-order bound. This gives
$$
 \lim_{M\to\infty}M^{3/2-b}(\log M)^{-s/2}\|G_M-B_M-G\|_{H_b}
     = |c_Q|\,\|e^{-by}(h'-h/2)\|_2>0 .
$$
A compactly supported solution of $h'=h/2$ vanishes. Likewise,
$$
 \lim_{M\to\infty}M^{-1/2-b}(\log M)^{-s/2}\|G_M-G\|_{H_b}
     =\delta_Q\,\|e^{-(b+1/2)y}P_h(y)\|_2>0 .
$$
In particular $G_M(t)$ eventually equals $G(t)$ at each fixed $t$, while its uncorrected error diverges in the full weighted norm.

## Exact signed remainder and a trace-class bound

The second-derivative estimate has a signed kernel. Put $\chi(x)=\{x\}(1-\{x\})$, $L_j=\prod_{i=0}^{j-1}(\partial_t-i-1/2)$, and
$$
 k_Q(x)=\tfrac12\sum_{d\mid Q}\mu(d)d\,\chi(x/d).
$$
On each mesh interval, integrating the interpolation error twice gives the trapezoid sum minus the integral as the integral of the second derivative against the nonnegative quadratic Peano kernel. Summing the meshes with their Möbius signs cancels their endpoint halves. As $f_t''(x)=x^{-5/2}(L_2h)(t+\log x)$, this gives the exact identity for $Q\mid M$
$$
 (G-G_M+B_M)(t)
 =\int_{\log M}^{\infty} e^{-3u/2} k_Q(e^u)(L_2h)(t+u)\,du .
$$
The $Q$-periodic function $k_Q$ has mean $c_Q$. It keeps the signed arithmetic of the source completion before any norm estimate.

Let $R_M$ denote the integral operator on the right acting on $L_2h$. A translation by $u\ge0$ has operator norm at most $2^{s/4}e^{bu}\langle u\rangle^{s/2}$ on $H_b$. Minkowski's inequality and $\|k_Q\|_\infty\le\prod_{\ell\mid Q}(1+\ell)/8$ now give
$$
 \|R_M\|_{H_b\to H_b}
 \le C_s\prod_{\ell\mid Q}(1+\ell)M^{b-3/2}\langle\log M\rangle^{s/2}.
$$
This estimate has no dependence on the location or diameter of a source. For an operator $B$ mapping a dense set of inputs to admissible sources, if $L_2B$ extends to a trace-class operator into $H_b$, the signed error on these inputs extends as $R_M L_2 B$. Its trace norm is bounded by the displayed coefficient times $\|L_2B\|_1$. The fourth-derivative remainder has the corresponding factorization using the bounded periodic fourth Bernoulli kernel and the boundary value of the third derivative; the latter is the negative integral of the fourth derivative to infinity. The same translation estimate gives the bound with $L_4B$, exponent $b-7/2$ and factor $\prod(1+\ell^3)$. No such derivative trace bound on the manuscript's growing projected input has been assumed.

## Arbitrary integer ceilings

A prescribed ceiling need not be divisible by $Q$. For any positive integer $M$ define
$$
 a_Q(M)=\sum_{d\mid Q}\mu(d)\{M/d\}.
$$
On the $d$-grid the coefficient of $f_t(M)$ in the tail sum minus $d^{-1}\int_M^\infty f_t$ is $\{M/d\}-1/2$. To see this, start at the next grid point, apply the trapezoid formula there, and expand the integral on the intervening interval about $M$. The remainder is bounded by $C d (|f_t'(M)|+\int_M^\infty |f_t''|)$, and $|f_t'(M)|\le\int_M^\infty |f_t''|$. Consequently the first quantitative estimate above holds for **every** integer ceiling upon replacing $G_M-B_M$ by
$$
 G_M-B_M+a_Q(M)\,M^{-1/2} h(t+\log M).
$$
For one prime $\ell$, $a_Q(M)=-(M\bmod\ell)/\ell$. Holding a nonzero residue fixed, the missed term in the continuum-only repair has norm asymptotic to
$$
 |a_Q(M)|\,M^{b-1/2}(\log M)^{s/2}\|e^{-by}h(y)\|_2.
$$
At $b=1/2$ this grows for $s>0$, even as its support escapes on the negative logarithmic wing. The residue correction is therefore consequential at the manuscript's order $s\ge3$. The accelerated derivative formula above was stated for $Q\mid M$.

## What the term does at a zeta zero

Put $H(z)=\int e^{zt}h(t)\,dt,\ q=1/2+z$, and $L_Q(q)=\prod_{\ell\mid Q}(1-\ell^{-q})\zeta(q)$. For this compact polar-free source the global Mellin transform is $H(z)L_Q(q)$. This follows by absolute unfolding for $\Re q>1$ and continuation; the half-twisted global theta column has rapid lower-tail decay by Poisson summation, and the pole at $q=1$ is removed by $H(1/2)=0$. For $0<\Re q<1$, the **finite** corrected moment is exactly
$$
 \int e^{zt}(G_M-B_M)(t)\,dt
   = H(z)\!\left(\sum_{\substack{n\le M\$n,Q)=1}} n^{-q}
       -\frac{\delta_QM^{1-q}}{1-q}\right).
$$
For the return integral this follows directly by Fubini on $0<u<M$. Pairing the pointwise remainder on $t\le\sup\operatorname{supp}h-\log M$ with $e^{zt}$ yields, at any fixed such $q$,
$$
 \int e^{zt}(G_M-B_M-G)(t)\,dt
       =-c_Q q\,H(z)M^{-q-1}+O_{h,Q,q}(M^{-\Re q-3}).
$$
Thus at a zero of $\zeta(q)$ the finite return subtracts the large local moment contribution to the stated accuracy, and the derivative repair cancels the next signed term. This uses the full coprime completion and its geometric continuum density. It makes no assumption about where the zeros lie. It provides an identity on a chosen arithmetic family, not a trace formula for all physical cutoffs.

### Endpoint polar moment and local realization for the two-shell source

At $q=1$ the apparent singularity in the finite law is removable. Differentiating $H$ in $z$ gives, for every $M$,
$$
 \int e^{t/2}(G_M-B_M)(t)\,dt=\delta_Q H'(1/2)
                         =\int e^{t/2}G(t)\,dt .
$$
This is a continuous moment in $H_{1/2}$ for $s>1$. Native total-polar-free columns annihilate it by local Mellin unfolding at $q=1$, where the idelic zeta integral is the additive integral up to a nonzero Haar factor. Thus $H(1/2)=0$ alone permits a surviving polar component of the completed column. Our explicit one-prime example has a double zero of $H$ there, one factor from the archimedean source and one from the finite shell. The polar component vanishes. The corrected compact smooth profile $k=G_M-B_M$ is then itself realizable as a raw, intrinsically polar-free local column: choose the even archimedean source $a_M(e^t)=\tfrac12e^{-t/2}k(t)$ and the finite unit-shell indicator. The zero moment of $k$ gives zero additive integral of $a_M$, while annular support gives zero value at the origin. The realization uses total polar freedom of the tensor product; the finite unit-shell indicator has nonzero additive integral by itself. The inner source radius can shrink with $M$. Additional finite masks or a prescribed dictionary of sources require separate estimates.

## Finite projections

Fix finitely many of these local inputs with linearly independent global output columns $G_1,\ldots,G_k$. Let $S_b:\mathbb C^k\to H_b$ have these columns and let $\widehat S_{b,M}$ have their corrected finite outputs, with or without derivative repair. The Gram matrix is continuous in $b$ by weighted domination and stays positive definite. On the compact interval $0\le b\le1/2$, $\sigma_{\min}(S_b)$ therefore has a positive lower bound $m$. If $\eta_M=\sup_b\|\widehat S_{b,M}-S_b\|<m/2$, a unit vector in the true span has distance at most $\eta_M/m$ from the approximate span. In the reverse direction the bound is $\eta_M/(m-\eta_M)$. Writing the projection difference as the sum of the two one-sided differences bounds its operator norm by the sum of these bounds. This gives the same rates, uniformly in width, for the orthogonal projections for this fixed dictionary. Composing with a fixed trace-class test gives the corresponding trace-norm rate. For an $\varepsilon$-resolvent of the compressed inclusion, the ordinary resolvent identity costs at most $1/\varepsilon$ times the projection-norm error, since the inclusion is contractive.

The completed span here is built from the explicit corrected output columns. The printed $S$-local masks, the complete width-dependent Wiener/Sobolev projections, and the orbital traces are different constructions. A transfer to a growing dictionary also requires controlling its smallest singular value and the growing column seminorms. These are the points at which the one-source proof stops.

[Earlier use of a continuum tail and Euler–Maclaurin corrections for a finite certificate](https://github.com/mccorvie/riemann-masullo/issues/5571#issuecomment-7241331546) · [Local unit sum](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch02_AdelicTheta/Sec3.lean#L432) · [Local Mellin unfolding](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch03_IdelicZeta/Sec3.lean#L2877) · [Trace comparison](https://github.com/mccorvie/riemann-masullo/issues/5571#issuecomment-7256043512)
