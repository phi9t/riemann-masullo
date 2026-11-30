# Quantitative frequency-transition asymptotics for the rational dual-row comparison

**Status:** classical derivation, independently checked in two mathematical review passes; not yet a kernel-checked theorem. This note is a partial contribution to [issue #7353](https://github.com/mccorvie/riemann-masullo/issues/7353), concerning the rational trivial-character, order-zero dual-row model. It does not prove the full global-to-local comparison or RH/GRH.

The qualitative disappearance of the local transition is already discussed in the [fixed-width edge note](https://github.com/mccorvie/riemann-masullo/issues/7353#issuecomment-7240228496). The refinement here is an explicit leading profile, sharp absolute mass of order \(B^{-1}\), and signed cancellation improving the integral to \(O(B^{-3})\). The separate nuclear result below is conditional on an explicitly stated reciprocal-zeta hypothesis.

## 1. Conventions and exact inputs

Use the Fourier convention
\[
\widehat b(\xi)=\int_{\mathbb R}b(x)e^{-2\pi i x\xi}\,dx.
\]
All source functions in the main scalar theorem are real and even. Flat additive pairings are over \(x>0\). Inner products are linear in the second variable.

Fix \(\ell=\log 2\), a real \(h\in C_c^\infty(0,\ell)\), and set
\[
k=(D^2-\tfrac14)h,\qquad h_2=(1+D)^4k.
\]
The source column \(f\) and fixed row profile \(c\) are defined by
\[
\widehat f(\xi)=\tfrac16\mathbf1_{0<|\xi|\le1}
|\xi|^{1/2}\bigl(\log(1/|\xi|)\bigr)^3,\qquad
c(z)=z^{-1/2}h_2(\log z)\quad(z>0),
\]
with zero extension and then even extension for \(c\). Thus \(c\) is supported in \(1<|z|<2\).

The column obeys
\[
f(0)=\frac{32}{81},\quad
\int_0^\infty f(x)\,dx=0,\quad
f(x)=O(1)\ (x\downarrow0),\quad
f(x)=O(x^{-3/2}(1+\log x)^3)\ (x\to\infty).
\tag{1}
\]
Its first derivative is \(O(x^{-2})\) at infinity. One obtains this by two integrations by parts in the sine integral for \(f'\): the second derivative of \(\xi\widehat f(\xi)\) is integrable and the endpoint terms vanish. The decay of \(f\) follows by splitting its cosine integral at \(1/x\) and integrating twice on the remainder. Compact Fourier support also gives bounded physical derivatives of every order. The value at zero follows from
\(2\cdot(1/6)\int_0^1z^{1/2}(\log(1/z))^3dz=32/81\).

For \(B\ge2\), put
\[
L=B^2,\quad a_B=-\log B,\quad
\varepsilon_B=(1+B^2)^{-1}.
\]
Let \(\sigma_B,\gamma_B\) be probability laws with
\[
\operatorname{supp}\sigma_B\subset[L-\varepsilon_B,L],
\qquad
\operatorname{supp}\gamma_B\subset[B-\varepsilon_B,B].
\tag{2}
\]
For \(C_\mu(r)=\mu([r,\infty))\), define
\[
\rho_B(t)=C_{\sigma_B}(e^t)+C_{\sigma_B}(e^{-t})-1,\qquad
b_B(y)=C_{\gamma_B}(e^{-y}).
\tag{3}
\]
These are the inversion-symmetric spatial and reflected-frequency masks in the
[pinned concrete family](https://github.com/mrshu/riemann-masullo/blob/f3299294b8ec02a06361b21b0ec29bc9935059ec/RiemannMasullo/Ch12_TraceGeometric/Sec4_ConcreteCofinalAnnularFamily.lean).
The actual theta construction uses smooth survival functions. The flat calculation below needs only (2), and permits nonsmooth laws; endpoint choices affect only null sets.

Set
\[
d_B=\log\frac{B}{B-\varepsilon_B}=O(B^{-3}),\quad
I_B=[a_B,a_B+\ell+d_B],\quad
\beta_B(w)=b_B(a_B+w).
\]
Then \(0\le\beta_B\le1\), it is nondecreasing, it is zero below zero, and it is one above \(d_B\). The spatial mask is one on
\([-\log(L-\varepsilon_B),\log(L-\varepsilon_B)]\).

For \(u=a_B+v\), the recentered clipped row has even Fourier profile
\[
c_{v,B}(z)=c(z)\beta_B(v-\log z)\qquad(z>0).
\tag{4}
\]
Let \(g_{v,B}=\mathcal F^{-1}c_{v,B}\),
\(f_u(x)=e^{-u/2}f(e^{-u}x)\), and
\(g_{u,L}(x)=e^{-u/2}g_{v,B}(e^{-u}x)\). Put
\(f_{u,L}(x)=\rho_B(\log x)f_u(x)\).

## 2. Flat scalar and theta interpretation

Define the flat scalar
\[
s_B(a_B+v)=
\int_0^\infty g_{v,B}(x)f(x)
[\rho_B(\log x+a_B+v)-1]\,dx.
\tag{5}
\]
This integral is absolutely convergent by the estimates below.

For \(0<\alpha<1/2\), write
\[
H_\alpha=L^2(\mathbb R,e^{2\alpha|t|}dt),\qquad
E^c b(t)=e^{t/2}
\left(\sum_{n\ge1}b(ne^t)-e^{-t}\int_0^\infty b(x)\,dx\right).
\]
Write \(E\) for uncentered theta periodization. The
[existing dual-row construction](https://github.com/mccorvie/riemann-masullo/issues/7353#issuecomment-7240174535)
constructs \(q_{\alpha,g_{u,L}}\) on the actual closed theta space and proves the centered-column pairing. Its approximation of \(Ef_u\) by centered annular columns extends that pairing to \(Ef_u\).

Disjoint Fourier supports give
\(\int_0^\infty g_{u,L}(x)f_u(x)\,dx=0\).
Consequently, for the smooth rows of that construction,
\[
s_B(u)=
\left\langle q_{\alpha,g_{u,L}},
E^cf_{u,L}-Ef_u\right\rangle_{H_\alpha}
=
\left\langle q_{\alpha,g_{u,L}},E^cf_{u,L}\right\rangle_{H_\alpha}.
\tag{6}
\]
There is no extra mean term in (6); adding one would count the canonical centering twice.

Equation (6) is an attributed classical input, not an existing Lean interface supplied by this note. The flat theorem is proved independently of the contour construction. Its theta corollary uses precisely (6).

## 3. Main theorem

Define
\[
G(v)=2\int_0^v e^{t/2}h_2(t)\,dt\quad(0\le v\le\ell),
\]
extended by zero outside \([0,\ell]\). The extension is continuous because the positive polar moment vanishes.

Uniformly over all laws satisfying (2) and \(v\in[0,\ell+d_B]\),
\[
\boxed{
s_B(a_B+v)
=
-\frac{32}{81B}e^{-v}G(v)+O_h(B^{-3}).
}
\tag{7}
\]
More explicitly, there exist \(B_0\ge2\) and \(C<\infty\), depending only on the fixed test, such that the absolute remainder is at most \(CB^{-3}\) for every \(B\ge B_0\), every permitted pair of laws, and every such \(v\).

It follows that
\[
\boxed{
\int_{I_B}|s_B(u)|\,du
=
\frac{C_h}{B}+O_h(B^{-3}),\qquad
C_h=\frac{32}{81}\int_0^\ell e^{-v}|G(v)|\,dv.
}
\tag{8}
\]
If \(h\ne0\), then \(C_h>0\): the absolute rate \(B^{-1}=L^{-1/2}\) is sharp.

The signed integral has additional cancellation:
\[
\boxed{
\left|\int_{I_B}s_B(u)\,du\right|
=O_h(B^{-3})=O_h(L^{-3/2}).
}
\tag{9}
\]
Through (6), the same scalar assertions hold at every \(0<\alpha<1/2\), with constants independent of \(\alpha\). This is a statement about these scalar values, not uniform bounds for the theta representatives or the other terms of the comparison.

## 4. Proof

### 4.1 Uniform Fourier-row estimates

The function \(\beta_B(v-\log z)\) has variation at most one. The product rule for bounded variation gives
\[
\|c_{v,B}\|_1\le C_h,\qquad
\operatorname{Var}(c_{v,B})\le C_h.
\]
Fourier inversion and Stieltjes integration by parts imply
\[
|g_{v,B}(x)|\le C_h\min(1,x^{-1})\quad(x>0).
\tag{10}
\]
No derivative of the narrowing cutoff is used.

Compact frequency support and \(|\cos t-1|\le t^2/2\) give
\[
|g_{v,B}(x)-g_{v,B}(0)|\le C_hx^2.
\tag{11}
\]
The same estimate holds for \(f(x)-f(0)\). Uniform boundedness therefore yields
\[
f(x)g_{v,B}(x)=f(0)g_{v,B}(0)+O_h(x^2)
\quad(0\le x\le1).
\tag{12}
\]

The sharp Fourier profile is
\(c_v^\sharp(z)=c(z)\mathbf1_{\log z<v}\).
The smooth and sharp profiles differ only where
\(\log z\in[v-d_B,v]\), so
\[
\|c_{v,B}-c_v^\sharp\|_1\le C_hd_B.
\]
Ordinary even Fourier inversion supplies the factor two:
\[
g_v^\sharp(0)=2\int_1^{e^v}c(z)\,dz
=2\int_0^v e^{t/2}h_2(t)\,dt=G(v).
\]
The integral is interpreted with the zero extension of \(h_2\). Its full value is zero for \(v\ge\ell\), as shown below. Thus
\[
g_{v,B}(0)=G(v)+O_h(B^{-3})
\tag{13}
\]
uniformly, including the endpoints of the changing-row layer.

### 4.2 Exact lower-cutoff moments

If \(S\) has law \(\sigma_B\), then
\[
1-\rho_B(\log r)
=
\mathbb P(S<r)+\mathbb P(S<1/r).
\]
The lower omission in the recentered source coordinate is
\(\mathbb P(x<e^{-u}/S)\). Tonelli gives
\[
\int_0^\infty \mathbb P(x<e^{-u}/S)\,dx
=e^{-u}\mathbb E[S^{-1}],
\tag{14}
\]
and
\[
\int_0^\infty x^2\mathbb P(x<e^{-u}/S)\,dx
=\frac{e^{-3u}}3\mathbb E[S^{-3}].
\tag{15}
\]
The support restriction (2), with \(u=-\log B+v\), gives
\[
e^{-u}\mathbb E[S^{-1}]
=\frac{e^{-v}}B+O(B^{-5}),\qquad
e^{-3u}\mathbb E[S^{-3}]=O(B^{-3})
\tag{16}
\]
uniformly for \(0\le v\le\ell+d_B\).

The lower omission is supported in \(x\lesssim B^{-1}\). Substituting (12) into it, then applying (14)--(16), gives its contribution to (5):
\[
-\frac{f(0)e^{-v}}B\,g_{v,B}(0)+O_h(B^{-3}).
\]
Using (13) changes this by only \(O_h(B^{-4})\).

### 4.3 Upper source tail

The upper omission starts at
\[
R_{B,v}=e^{-u}(L-\varepsilon_B)\asymp B^3.
\]
Equations (1) and (10) give
\[
\left|\text{upper contribution}\right|
\le C_h\int_{R_{B,v}}^\infty
x^{-5/2}(1+\log x)^3\,dx
\le C_hB^{-9/2}(1+\log B)^3.
\tag{17}
\]
This is \(O_h(B^{-3})\). Combining the lower and upper terms proves (7).

### 4.4 Polar moments and the signed cancellation

Integration by parts, with no boundary terms because of compact support, gives
\[
\int e^{\lambda t}h_2(t)\,dt
=(1-\lambda)^4(\lambda^2-\tfrac14)
\int e^{\lambda t}h(t)\,dt.
\]
At \(\lambda=\pm1/2\), both moments vanish:
\[
\int_0^\ell e^{t/2}h_2(t)\,dt
=
\int_0^\ell e^{-t/2}h_2(t)\,dt=0.
\tag{18}
\]
In particular \(G(\ell)=0\). Fubini on the compact triangle gives
\[
\begin{aligned}
\int_0^\ell e^{-v}G(v)\,dv
&=2\int_0^\ell e^{t/2}h_2(t)
\left(\int_t^\ell e^{-v}\,dv\right)dt\\
&=2\int_0^\ell e^{-t/2}h_2(t)\,dt
-2e^{-\ell}\int_0^\ell e^{t/2}h_2(t)\,dt\\
&=0.
\end{aligned}
\tag{19}
\]
The interval length is uniformly bounded. Integrating (7) proves (9); applying
\(\big||z|-|w|\big|\le|z-w|\) before integration proves (8).

If \(C_h=0\), continuity forces \(G=0\), hence \(h_2=0\). The compactly supported solution of
\((1+D)^4k=0\) is zero by uniqueness for its constant-coefficient ODE, and then the same argument for \((D^2-\tfrac14)h=0\) gives \(h=0\). Thus \(C_h>0\) for nonzero \(h\).

## 5. A separate column estimate

For an integrable BV source \(b\), put
\[
F_b(x)=\sum_{n\ge1}b(nx)-x^{-1}\int_0^\infty b.
\]
Comparison with the mean on each interval \([(n-1)x,nx]\) gives
\[
|F_b(x)|\le\operatorname{Var}(b),\qquad
\|E^cb\|_{H_\alpha}^2
=\int_0^\infty e^{2\alpha|\log x|}|F_b(x)|^2dx.
\tag{20}
\]
The continuum term must be kept together with the sum.

A lower omitted source at scale \(\delta\) has
\(|F_b(x)|\lesssim\min(1,\delta/x)\), and hence
\(\|E^cb\|_{H_\alpha}\lesssim_\alpha\delta^{1/2-\alpha}\).
For the upper omitted source at scale \(R\), the bounds on \(f,f'\), mask variation, and a sum-integral comparison give the sufficient estimate
\[
\|E^cb\|_{H_\alpha}
\lesssim_\alpha
R^{-3/4+\alpha/2}(1+\log R)^{3/2+3\alpha}.
\tag{21}
\]
For example, use
\(|F_b(x)|\lesssim\min(R^{-1},R^{-1/2}(1+\log R)^3/x)\)
and split the integral at the crossing point.

Centered periodization commutes with normalized dilation, and
\(\|\tau_u\|_{H_\alpha\to H_\alpha}\le e^{\alpha|u|}\).
Here \(\delta\asymp B^{-1}\), \(R\asymp B^3\), so
\[
\boxed{
\|E^cf_{u,L}-Ef_u\|_{H_\alpha}
\lesssim_{\alpha,h} B^{2\alpha-1/2},
\quad u\in I_B.
}
\tag{22}
\]
The upper-source term has the smaller order
\(B^{(5/2)\alpha-9/4}(1+\log B)^{3/2+3\alpha}\).
In particular, (22) is a decay bound only for \(\alpha<1/4\).

## 6. Conditional nuclear transition theorem

For additive sources and logarithmic profiles, respectively, use
\[
M_b(s)=\int_0^\infty b(x)x^{s-1}\,dx,\qquad
\mathcal M F(s)=\int_{\mathbb R}F(t)e^{(s-1/2)t}\,dt.
\]
For a general vector in a one-sided weighted Hilbert space, the latter is interpreted in the \(L^2\) Plancherel sense on the relevant vertical line.

Define
\[
\mathcal J_\beta=
\int_{\mathbb R}
\frac{|\zeta(\tfrac12+\beta+i\tau)|^{-2}}{1+\tau^2}\,d\tau.
\tag{23}
\]
This note does not prove its finiteness.

Fix \(0<\alpha<1/2\). Suppose
\[
\max(0,2\alpha-\tfrac12)<\beta<\alpha,\qquad
\mathcal J_\beta<\infty.
\tag{24}
\]
For the smooth actual rows, set
\[
R_{\alpha,B}=
\int_{I_B}(E^cf_{u,L}-Ef_u)\otimes q_{\alpha,g_{u,L}}\,du.
\]
Then
\[
\boxed{
\|R_{\alpha,B}\|_1
\lesssim_{\alpha,\beta,h}
\sqrt{\mathcal J_\beta}\,
B^{2\alpha-\frac12-\beta}\longrightarrow0.
}
\tag{25}
\]
The same bound holds for the integral of the product of the two factor norms.

### Proof and exact arithmetic input

Uniform BV on a fixed annulus gives
\[
|M_{c_{v,B}}(\tfrac12-\beta+i\tau)|
\lesssim_h (1+|\tau|)^{-1}.
\]
For real rows, the cosine Mellin factor and functional equation give
\[
\frac{M_g(1-s)}{\zeta(s)}
=
\frac{M_c(s)}{\zeta(1-s)}.
\tag{26}
\]
For complex rows \(M_c\) must be replaced by \(M_{\bar c}\) in the corresponding conjugate-linear row expression; the main theorem avoids that convention change by taking real \(h\).

On \(s=\tfrac12-\beta+i\tau\), the multiplier in (26) has squared \(L^2\) norm at most \(C_h\mathcal J_\beta\). Mellin Plancherel makes it a bounded functional on
\(H_{-\beta}=L^2(e^{-2\beta t}dt)\).
The inclusion \(H_\alpha\hookrightarrow H_{-\beta}\) is contractive for \(\beta<\alpha\).

For a genuine polar-free theta-core vector \(Eb\), the identity
\(\mathcal M(Eb)(s)=\zeta(s)M_b(s)\) cancels the zeta factor. Weighted Mellin Parseval directly on this same line recovers \(\int_0^\infty g(x)b(x)dx\). No contour shift or zero-free half-plane is assumed. The BV annular row has \(g(x)=O(\min(1,x^{-1}))\), so the required weighted \(L^2\) condition holds for \(\beta<1/2\). Density identifies this restriction with the existing theta dual. Centered compact columns follow by the same canonical polar-corrector limit as in the source construction.

Translation multiplies the row Mellin factor by \(e^{u(1/2-s)}\). Thus
\[
\|q_{\alpha,g_{u,L}}\|_{H_\alpha}
\lesssim_h \sqrt{\mathcal J_\beta}\,e^{\beta u}
\lesssim_h \sqrt{\mathcal J_\beta}\,B^{-\beta}
\quad(u\in I_B).
\]
For each fixed \(B\), the actual smooth column and dual-row maps are norm-continuous in \(u\). Their rank-one product is therefore strongly measurable, and the product-norm bound gives a trace-class Bochner integral on the compact interval. Combining with (22), bounded interval length, and the rank-one trace-norm formula proves (25).

Finiteness of \(\mathcal J_\beta\) excludes zeros on that one vertical line. It does not justify a zero-free half-plane, nor finiteness at other widths. The generic-line estimate
\(|\zeta|^{-1}\le\exp(C\log^2(2+|\tau|))\)
in the current edge argument does not imply (23). Proving (23) for every \(0<\beta<1/2\) would itself exclude every right-hand zero and imply RH by symmetry; no such assertion is made here.

This is one sufficient route to (25). It is not a necessary condition for boundedness of a theta-space functional, since other ambient extensions may differ by functionals annihilating the theta space.

## 7. Boundary of the contribution

- The main result concerns the local changing-row layer \(I_B\), not the full global-minus-local trace discrepancy.
- The signed \(O(B^{-3})\) estimate does not imply nuclear-norm smallness. Equation (25) is a separate conditional theorem.
- The genuine global output-mask term \(\langle q_u,M_L^2Ef_u\rangle\) is absent from (5). Its exterior edge contribution survives the local calculation.
- Scalar independence of \(\alpha\) does not establish width-uniform row norms, Gram exhaustion, or local width-\(L^1\) convergence of the other comparison terms.
- Inserting a finite theta projection can destroy the full unmasked trace-zero pairing. Its finite-stage correction must be retained.
- Admitted spectral-jet projections in #7748 and finite theta-span Gram projections are not identified here.
- The fixed-input nuclear lift and lower-mask exhaustion already exist in #7748; they are dependencies, not new claims of this note.
- No numerical experiment is used as a proof. No RH/GRH conclusion or exterior-zero cancellation is assumed.

See [SPEC.md](SPEC.md) for the contribution contract and [FORMALIZATION.md](FORMALIZATION.md) for the formal interface work.
