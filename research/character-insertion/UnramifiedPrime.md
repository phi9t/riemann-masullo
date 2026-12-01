# A good prime on a complex Dirichlet component

Fix a primitive Dirichlet character $\chi$ and a prime $p$ prime to its conductor. Let $u=\log p$, $a=p^{-1/2}$ and $\alpha=a\chi(p)$. We use the positive-exponent Mellin transform, translation $\tau_v f(t)=f(t+v)$, and the angular component with physical profile $\tilde\chi^{-1}f(\log|g|)$. With these conventions the unramified adjoint Tate ratio is
$$
 v(z)=\frac{1-\bar\alpha e^{uz}}{1-\alpha e^{-uz}},\qquad
 V=-\bar\alpha\,\tau_{-u}+(1-a^2)\sum_{n\ge0}\alpha^n\tau_{nu}.
$$
Indeed the local zeta integrals of the self-dual unit-ball test involve the Euler factors for $(\chi,1/2+z)$ and $(\bar\chi,1/2-z)$. Dividing and expanding gives the displayed identity, with $|v(i\xi)|=1$. [Local functional equation](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch03_IdelicZeta/Sec3.lean) · [Angular convention](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/Ch10_TraceSpectral/Sec2.lean)

Let $P_y$ multiply by the indicator of $[y,\infty)$ in flat $L^2(\mathbb R,dt)$ and let $C_k$ convolve with $k\in C_c^\infty(\mathbb R;\mathbb C)$. Then the smoothed relative boundary is trace class and, for every $y$,
$$
 \operatorname{Tr}\big(C_k(VP_yV^*-P_y)\big)
  =u\sum_{m\ge1}\big(\alpha^m k(mu)+\bar\alpha^{\,m}k(-mu)\big).
$$

To see the sign and orientation, write $t=y+x+ju$, $0\le x<u$, on each translation fiber. Put $h=(1-a^2)^{1/2}\sum_{r\ge0}\alpha^r e_{-r}$. The image under $V$ of the subspace of nonnegative indices contains all $e_j$ for $j\ge1$, since $V^*e_j$ then has nonnegative support. The components on the remaining indices are all multiples of $h$, and $Ve_0=-\bar\alpha e_1+\sqrt{1-a^2}\,h$. Thus the difference is $hh^*-e_0e_0^*$. Its diagonal sum vanishes. For $m>0$ its entries in positions $(j,j+m)$ sum to $(1-a^2)\sum_{r\ge0}\alpha^{r+m}\bar\alpha^r=\alpha^m$. The entries below the diagonal give the conjugate. The convolution paired with the $(i,j)$ entry has interval trace $u k((j-i)u)$. These cell operators have uniformly bounded trace norms by a smooth Fourier expansion on a larger interval. Absolute summability of the fiber entries justifies summing their traces. [Untwisted cell trace and physical cutoff convention](https://github.com/phi9t/riemann-masullo/blob/ff6de75ef5c9d21bd8a5eef78bfbaba1225520e0/research/prime-insertion/PrimeInsertion.md)

For the quartic character modulo 5 with $\chi(2)=i$, take a real bump supported in $(u/2,3u/2)$ with $k(u)=1$, $u=\log2$. The relative trace is $i\log(2)/\sqrt2$. The conjugate character changes its sign. Each complex component therefore needs both oriented coefficients. In the geometric explicit formula the convention for the global logarithmic derivative also supplies its overall sign. [Upstream centered prime terms](https://github.com/mccorvie/riemann-masullo/blob/ac4d0aebe8d5e7e30ec1129e1c8c1f22981d7594/RiemannMasullo/AppB_AnalyticNT/Sec4b.lean)

This calculation advances the good-prime part of the character extension. Identifying a signed narrow global trace with a physical geometric trace for all conductors and number fields remains open. The accompanying check computes the matrix entries from the shift series and pairs them with oriented samples. [Run the complex-fiber check](check_character.py)
