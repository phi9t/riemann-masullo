# A one-moment calibration for a physical source wall

This model isolates how an upper support wall competes with a resolvent parameter. Every zero-moment trial supported below the wall is allowed. It involves no zeta function or assumed zero.

On the half-line let $H_b=L^2(e^{2bt}\langle t\rangle^sdt)$, $0<p<w$, $s>1$, and $\ell f=\int_0^\infty e^{pt}f(t)\,dt$. In $H_w$, the Riesz vector is $r(t)=e^{(p-2w)t}\langle t\rangle^{-s}$. Write $M=\|r\|_w^2$, $u=r/\sqrt{M}$, and $E_w=\mathbf C u$. Fix an interval $0<d<d_0\le p$ with $b=p-d$. At these widths, zero-moment compactly supported trials are dense in $H_b$. Indeed, a compactly supported input's moment can be canceled by a correction on $[T,2T]$ of norm equal to the absolute moment divided by $(\int_T^{2T} e^{2dt}\langle t\rangle^{-s}dt)^{1/2}$, which diverges in the denominator. The true omitted projector on $E_w$ is the identity.

## Exact scalar at finite log aperture

Let $Q_{b,R}$ orthogonally project onto the zero-moment subspace supported in $[0,R]$. Its squared residual on $u$ is the scalar normal operator $a_R$ on $E_w$. The exact formula follows by separately taking the orthogonal projections on and off $[0,R]$:

$$
 K_R(d)^2=\int_0^R e^{2dt}\langle t\rangle^{-s}\,dt,\qquad
 a_R(d)=\|1_{t>R}u\|_b^2+
 \frac{|\ell(1_{[0,R]}u)|^2}{K_R(d)^2}.
$$

The numerator tends to $M>0$. Uniformly in $d$, the tail term is bounded by $e^{-4(w-p)R}/[4(w-p)M]$; more precisely it is $O(e^{-[4(w-p)+2d]R})$. The resolvent approximation is $F=\epsilon/(a_R+\epsilon)$; the trace norm error for the identity probe is $1-F$. Write $I_R(\epsilon)=\int_0^{d_0} (1-F)\,dd$.

## How the two schedules differ

For each fixed $d>0$, $K_R(d)^2\sim e^{2dR}R^{-s}/(2d)$ by l’Hôpital’s rule. The tail term in $a_R$ decays faster than the resulting main term. If $\epsilon=e^{-\kappa R}$, $\kappa>0$, then $1-F\to1$ for $d<\kappa/2$ and $1-F\to0$ for $d>\kappa/2$. Since $0\le1-F\le1$, dominated convergence gives

$$
 I_R(e^{-\kappa R})\longrightarrow\min(d_0,\kappa/2).
$$

For a polynomial $\epsilon=R^{-q}$, $q>0$, write $h=s-1$, fix $0<\delta<q$, and put $d_\pm=(h+q\pm\delta)\log R/(2R)$. For $0\le d\le d_-$, split $K_R^2$ at $R/\log R$. The exponential on the first part is bounded by $e^{h+q}$, and the second part is at most $C(\log R)^hR^{q-\delta}$ by integrating the polynomial weight. Hence $\epsilon K_R^2\to0$ uniformly here, so $1-F=1-o(1)$.

For $d\ge d_+$, integrating over the terminal interval of length $R/[2(1+dR)]$ gives $K_R^2\ge c\,R^{-h} e^{2dR}/(1+dR)$. Thus $1-F\le a_R/\epsilon\le C R^{q+h}(1+dR)e^{-2dR}+C R^q e^{-4(w-p)R}$. The integral of this bound to $d_0$ is $O(R^{-1-\delta}\log R)+O(R^q e^{-4(w-p)R})$. Squeezing between $d_-(1-o(1))$ and $d_++o(\log R/R)$, then taking $\delta\downarrow0$, yields

$$
 I_R(R^{-q})\sim\frac{s-1+q}{2}\frac{\log R}{R}.
$$

The polynomial power is in **log aperture** $R$. A polynomial power in the physical radius $X=e^R$ gives the exponential schedule above.

## Reproduce the numerical check

The parameters are $s=3,p=1/4,w=1/2,d_0=1/5$. The standard-library script evaluates the explicit formula by degree-15 Gauss quadrature on dyadic panels, and repeats it with bisected panels for a convergence check. The two schedules use $q=1,\kappa=1/10$. In the numerical range $R\ge128$, dropping the norm tail changes the integrated defect by at most $d_0 e^{-R}/(M\epsilon)$. Truncating the integrals for $M$ and the numerator at 160 leaves an absolute moment tail at most $2e^{-80}$. The quadrature refinement is a numerical check, not an interval certificate.

Run from this directory in the Vaso Insula:

~~~sh
tools=/vaso/tools/insula-doom-uv-bc95e5b
"$tools/doom-language-tools/uv/uv" run --offline --no-project \
  --python "$tools/doom-python/managed/cpython-3.12.16-linux-x86_64-gnu/bin/python3" \
  wall_calibration.py
~~~

Observed inside Argonaut Insula on 2026-12-01 (request `c15f2d2d78ad45ef93a41de0d1e114e6`, exit 0):

| Log aperture | Integral, polynomial schedule | Integral, exponential schedule | Polynomial integral / leading term |
| ---: | ---: | ---: | ---: |
| 128 | 0.06483870 | 0.09856815 | 1.14033 |
| 512 | 0.02068625 | 0.06589884 | 1.13186 |
| 2048 | 0.00625088 | 0.05495380 | 1.11934 |
| 8192 | 0.00182821 | 0.05148892 | 1.10804 |
| 32768 | 0.00052286 | 0.05043541 | 1.09857 |

The largest absolute change after bisecting the quadrature panels was `1.139e-11`. The exact exponential-schedule limit for this interval is 0.05.
