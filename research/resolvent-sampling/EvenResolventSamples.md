# Even resolvent samples detect exterior zeros

Fix a number field $F$, a unitary Hecke character $\chi$ of its idèle class group, and $0<\alpha\le 1/2$. Let $w=\rho-1/2$ range over the distinct sites of positive divisor order of the continued completed Hecke $L$-function, and let $m_w$ be that order. For $\Re s>1$, the full shift-by-two resolvent minus the resolvent of the open window $|\Re w|<\alpha$ is
$$
 E_{\alpha,\chi}(s)=\sum_{|\Re w|\ge\alpha}m_w
 \left(\frac1{s-w}-\frac1{s+2-w}\right).
$$
The upstream exterior-resolvent theorem gives this unconditionally convergent sum with precisely this sign and includes both window edges. [Exterior resolvent](https://github.com/phi9t/riemann-masullo/blob/f5ad6d000f3a917f515fd88e6e7f7abb6961546b/RiemannMasullo/Ch01_Introduction/Sec4.lean#L10642) · [Half-plane criterion](https://github.com/phi9t/riemann-masullo/blob/f5ad6d000f3a917f515fd88e6e7f7abb6961546b/RiemannMasullo/Ch01_Introduction/Sec4.lean#L10545)

**Fixed-width criterion.** For every fixed integer $J\ge0$,
$$
 \boxed{\quad E_{\alpha,\chi}(2+2n)=0\ \text{for every integer }n\ge J
 \quad\Longleftrightarrow\quad
 |\Re w|<\alpha\ \text{for every completed zero}.\quad}
$$
In particular, any exterior zero forces unequal samples at arbitrarily large even integers. Fix a continuous multiplicative right inverse $\tau$ of the idèle class norm. Applying the criterion to every $\chi$ trivial on the image of $\tau$ is equivalent to the fixed-width conclusion of #5571 that the exterior zero sum vanishes for every compact Bruhat test vanishing on the norm-one classes. The step still required for #5571 is to establish the sample identities from the proposed arithmetic or geometric comparison. [Fixed-width trace characterization](https://github.com/phi9t/riemann-masullo/blob/f5ad6d000f3a917f515fd88e6e7f7abb6961546b/RiemannMasullo/Ch12_TraceGeometric/Sec5.lean#L1174)

The two upstream-typed Lean declarations prove the individual-character criterion and its equivalence to the fixed-width trace statement on the full even progression ($J=0$). The argument below also gives the tail version for each fixed $J$. [Hecke and trace statements](../../RiemannMasullo/Ch12_TraceGeometric/Sec5_EvenResolvent.lean)

## Proof by ordinary moments

On the exterior sites put $v_w=w/2-1-J$. The exterior sites form a countable set with no finite accumulation point. The affine map is injective, and the critical strip gives $\Re v_w\le-3/4-J$. Twice the sample at $2+2(J+j)$ equals
$$
 \sum_w m_w\big((j-v_w)^{-1}-(j+1-v_w)^{-1}\big).
$$
If all samples vanish, summing finitely many adjacent differences from $k$ to $N-1$ and dividing by $N-k$ gives
$$
 \sum_w\frac{m_w}{(k-v_w)(N-v_w)}=0 \qquad (0\le k<N).
$$
At $(k,N)=(0,1)$, unconditional convergence in $\mathbb C$ gives absolute summability of $b_w=m_w/[(-v_w)(1-v_w)]$. Subtract the identities at $k=0,1$ to get $\sum_w b_w/(N-v_w)=0$ for every $N\ge2$. The continuous function $g(x)=\sum_w b_w x^{1-v_w}$ on $[0,1]$, with $g(0)=0$, has these sums as its ordinary moments at degrees $N-2$. Uniform convergence justifies integration, and polynomial density gives $g=0$. At $x=e^{-y}$ this yields $\sum_w b_w e^{v_w y}=0$ for all $y\ge0$. Discrete exponential uniqueness forces every $b_w=0$, whereas $m_w>0$ at every site. Thus the exterior is empty. Conversely, its empty sum vanishes at every sample. [General Lean sampling lemmas](../../RiemannMasullo/ForMathlib/Analysis/Complex/IntegerResolvent.lean) · [Upstream exponential uniqueness](https://github.com/phi9t/riemann-masullo/blob/f5ad6d000f3a917f515fd88e6e7f7abb6961546b/RiemannMasullo/ForMathlib/Analysis/Complex/ExpSumUniqueness.lean#L116)

## A quantitative single sample for the Riemann zeta function

Write $w=a+i\gamma$ and $K(w)=(2-w)^{-1}-(4-w)^{-1}$. With $x=2-a$, $y=4-a$ and $t=\gamma^2$, direct subtraction gives
$$
 -\Re K(w)=\frac{2(t-xy)}{(t+x^2)(t+y^2)}.
$$
For $|a|\le1/2$ and $|\gamma|\ge4$ this yields the uniform bounds
$$
 \frac{1}{8(1+\gamma^2)}\ \le\ -\Re K(w)\ \le\ \frac{17}{8(1+\gamma^2)}.
$$
Indeed, $3/2\le x\le5/2$, $7/2\le y\le9/2$ and $t\ge16$. Hence $xy\le45/4\le3t/4$, $x^2\le t/2$ and $y^2\le3t/2$. The numerator is at least $t/2$ and the denominator at most $15t^2/4<4t^2$. The upper bound follows from $2(t-xy)\le2t$, $(t+x^2)(t+y^2)\ge t^2$, and $2/t\le17/[8(1+t)]$.

For $\zeta$, all nontrivial zeros of positive ordinate at most $4$ lie on the critical line by the verified-height theorem of Platt and Trudgian. Conjugation gives the result for negative ordinates. The alternating Dirichlet series for $(1-2^{1-s})\zeta(s)$ is strictly positive on the real interval $0<s<1$, so that interval contains no zero. Thus at every positive width $\alpha$, each omitted zero has $|\gamma|>4$. The upstream unconditional complex sum converges absolutely, so taking its real part gives
$$
 \frac18\sum_{|a|\ge\alpha}\frac{m_w}{1+\gamma^2}
 \ \le\ -\Re E_{\alpha,\zeta}(2)\ \le\
 \frac{17}{8}\sum_{|a|\ge\alpha}\frac{m_w}{1+\gamma^2}.
$$
In particular, $\Re E_{\alpha,\zeta}(2)=0$ exactly when all completed zeros are in the open window. For $T\ge0$, a bound $|\Re E_{\alpha,\zeta}(2)|\le\varepsilon<1/[8(1+T^2)]$ excludes every omitted zero with $|\gamma|\le T$, since each multiplicity is a positive integer. The same bounds and criterion hold for a fixed unitary Hecke character once all its positive-order sites with $|\gamma|<4$ have been checked to lie inside the window. There are finitely many to check by local finiteness in the closed critical strip. [Platt and Trudgian, *Bulletin of the London Mathematical Society* 53 (2021), 792–797](https://doi.org/10.1112/blms.12460)

Let $\mathcal R_{\mathrm{full}}(2)$ and $\mathcal R_{\mathrm{line}}(2)$ denote the sums of $m_wK(w)$ over all nontrivial zeta zeros and over those on the critical line, respectively. Absolute convergence gives $E_{\alpha,\zeta}(2)\to\mathcal R_{\mathrm{full}}(2)-\mathcal R_{\mathrm{line}}(2)$ as $\alpha\downarrow0$. The preceding lower bound makes RH equivalent to equality of the real parts at this single point. This criterion uses the bare shift-by-two kernel with positive multiplicities. The compact probe in the next section introduces the complex factors $h(w)$, whose phases can cancel. An independent evaluation of the line-only or open-window sum remains necessary.

Put $D(s)=\xi'(s)/\xi(s)$ with $\xi(s)=\tfrac12 s(s-1)\pi^{-s/2}\Gamma(s/2)\zeta(s)$. Logarithmic differentiation of the Hadamard product gives $\mathcal R_{\mathrm{full}}(2)=D(5/2)-D(9/2)$, since the constant and the $1/\rho$ corrections cancel in the difference. Pairing the positive and negative ordinates of the critical-line zeros gives the explicit criterion
$$
 \mathrm{RH}\quad\Longleftrightarrow\quad
 \sum_{\substack{\gamma>0\\ \zeta(1/2+i\gamma)=0}}
 \frac{4m_\gamma(\gamma^2-8)}{(\gamma^2+4)(\gamma^2+16)}
 = D(9/2)-D(5/2)
 = 0.088522684231719311377\ldots .
$$
Each distinct positive ordinate occurs once in this sum and $m_\gamma$ records its multiplicity. The displayed decimal comes from $D(s)=1/s+1/(s-1)-\tfrac12\log\pi+\tfrac12\psi(s/2)+\zeta'(s)/\zeta(s)$, where $\psi=\Gamma'/\Gamma$. The sign bound gives an unconditional upper bound on the line sum of $D(9/2)-D(5/2)$. An independent proof of the reverse inequality would establish RH. [Kudryavtseva, Saidak and Zvengrowski, *Riemann and his zeta function*, p. 27, equations (32)–(36)](https://mathstats.uncg.edu/number-theory/wp-content/uploads/sites/6/2018/01/rie.pdf#page=27)

## An arithmetic target for the rational detector

Take the project's real $H\in C_c^\infty((A,B))$ with $0<A<B<\log2$, and $h(z)=\int H(v)e^{zv}\,dv$. The three moments $h(0),h(-1/2),h(1/2)$ vanish, $h(w)\ne0$ at every centered nontrivial zeta zero, and $\sum_w m_w|h(w)|<\infty$. Define the open-window sum $R_\alpha(s)=\sum_{|\Re w|<\alpha}m_wh(w)/(s-w)$. For every real $s>1/2$, the corresponding **all-zero** sum equals
$$
 A_H(s)=h(s)\frac{\zeta'}{\zeta}(s+\tfrac12)
       -\sum_{j\ge0}\frac{h(-\tfrac12-2j)}{s+\tfrac12+2j}.
$$
Indeed, apply the explicit formula to $H_y(t)=H(t-y)$ and integrate against $e^{-sy}\,dy$ on $y\ge0$. The two polar moments vanish. At every $p^k$ with $k\ge1$ the reflected sample vanishes and the positive sample integrates to $p^{-ks}h(s)$, since $k\log p>B$. The explicit formula subtracts the prime-power row and its Dirichlet series is $-\zeta'/\zeta(s+1/2)$. It also subtracts the real-place kernel, whose expansion on the support is $\sum_{j\ge0}e^{-(1/2+2j)t}$. This gives the second term. Absolute convergence follows from $\sum_w m_w|h(w)|<\infty$, $s+1/2>1$ for the prime powers, and $A>0$ for the real-place series. [Detector construction](https://github.com/phi9t/riemann-masullo/blob/f5ad6d000f3a917f515fd88e6e7f7abb6961546b/research/prime-moments/GammaMoments.md#L20) · [Signed explicit formula](https://github.com/phi9t/riemann-masullo/blob/f5ad6d000f3a917f515fd88e6e7f7abb6961546b/research/signed-comparison/SignedComparison.md#L89)

For any integer $J\ge0$, the identities $R_\alpha(2+2n)=A_H(2+2n)$ for all $n\ge J$ are equivalent to absence of exterior zeta zeros. Indeed, on the subprogression $s=4+2J+2j$ the difference has coefficients $m_wh(w)/2$ and denominators $j+2-(w/2-J)$. The sites satisfy $\Re(w/2-J)\le1/4$, so the integer-resolvent moment lemma forces each exterior coefficient to vanish. Each coefficient is nonzero at a zero. This gives a specific arithmetic target on any tail of the even integers.

The [rational scalar check](check_rational_scalar.py) evaluates the full scalar independently by differentiating $\xi$ and by its logarithmic derivative formula. It checks the paired kernel against the first ten positive ordinates. The remainder after ten pairs includes unmeasured critical-line zeros.
