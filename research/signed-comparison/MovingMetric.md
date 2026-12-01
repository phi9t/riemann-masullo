# Intrinsic positive-order trace of a moving sharp coprime probe

The positive-order polar-free projection changes the trace by a summable amount on a polynomial aperture. The arithmetic modulus and the reflected Tate phase can use independent sets of primes.

Put $R=2+Y$, fix $s>0$ and $|L|\le C_L\log Y$, and take $T=\log M=R^\beta$. In the normalized rational principal chart, let $Q$ be squarefree and let $S$ be a prime set, both supported at primes $\le Y$. For fixed $k_0\in C_c^\infty(\mathbb R)$, set $k=(\partial+1/2)k_0$ and
$$
 G_M(t)=\sum_{\substack{n\le M\\(n,Q)=1}}n^{-1/2}k(t+\log n-L)
       -d_Q\sqrt M\,k_0(t+\log M-L),\qquad
 d_Q=\prod_{p\mid Q}(1-p^{-1}).
$$
Write $t_{S,s}$ for the trace of
$$
 A_S=M_\rho C_{G_M}U_S^*M_\gamma U_S
$$
compressed to the intrinsic polar-free band in $W_s=L^2(\langle t\rangle^sdt)$. Here $|\rho|\le1$, $\rho=1$ on $[-T+1,T-1]$, and $\rho=0$ outside $[-T,T]$. The reflected mask $\gamma$ is the distribution function of a probability law on $[b,b+1]$, $b=-T/2$. Hard edges are allowed.

The two native inputs concern $W_s$ and the flat space $F=L^2(dt)$, with $J:W_s\to F$ the same-representative inclusion. First, $J\operatorname{ran}P_s$ lies in the flat polar-free band $U_S^*\operatorname{ran}B$ defined below. Second, $U_S^*h\in\operatorname{ran}P_s$ for each $h\in C_c^\infty((b,\infty))$ with $\langle e_b,h\rangle=0$. These are the pinned local chart identifications. [Same-representative inclusion](https://github.com/mccorvie/riemann-masullo/blob/64d9855b821c6fe12ee1f357aeaca040637effbd/RiemannMasullo/Ch12_TraceGeometric/Sec4_PolarProjectionDefectLimit.lean#L1400) · [Smooth-generator inclusion](https://github.com/mccorvie/riemann-masullo/blob/64d9855b821c6fe12ee1f357aeaca040637effbd/RiemannMasullo/Ch12_TraceGeometric/Sec4_PolarProjectionDefectLimit.lean#L1433)

**Theorem.** Under the two native-band identifications in the project’s positive-order argument, for every fixed $\beta>4$,
$$
 \boxed{\displaystyle
 |t_{S,s}-t_{S,0}|
 \ll_{s,k_0,C_L,\beta}
 \frac{R^{9+C_L/2}}{T}+e^{-c_\beta R\log R}.}
 \tag{1}
$$
In particular, $\beta=12+\lceil C_L/2\rceil$ gives $O(R^{-3})$ per endpoint and $O(R^{-2})$ for the **sum of the absolute metric errors** over a chain of distinct prime insertions. The modulus, translation and radius laws are held fixed within each chain. [research/prime-insertion/WeightedProjection.md, native subspaces](https://github.com/phi9t/riemann-masullo/blob/ff6de75ef5c9d21bd8a5eef78bfbaba1225520e0/research/prime-insertion/WeightedProjection.md#L18)

**Proof.** Write $U=U_S$, $w(t)=\langle t\rangle^s$, and let $B$ be the flat projection in reflected coordinates,
$$
 B=1_{[b,\infty)}-|e_b\rangle\langle e_b|,
 \qquad e_b(t)=1_{t\ge b}e^{-(t-b)/2}.
$$
Factor the **fixed** $k_0=\sum h*j$ into compact smooth factors. For each pair let $h_M$ denote the sharp kernel above formed with $h$ in place of $k_0$. Thus $G_M=\sum h_M*j$, including the negative continuum term. The exact projected row and column formula gives
$$
 t_{S,s}-t_{S,0}=-\sum\int \langle (I-P_s)r_u,c_u\rangle_{W_s}\,du,
\quad
 \begin{cases}
 g_u=B[\gamma(\cdot)\overline{j(u-\cdot)}],\\
 r_u=w^{-1}U^*g_u,\\
 c_u=\rho\,U^*h_M(\cdot-u).
 \end{cases}                                                     \tag{2}
$$
Here $P_s$ is the native weighted projection. Formula (2) uses rectangular trace cyclicity only for the compact-output ambient lift. The weighted compression remains in the integrand. [research/prime-insertion/WeightedProjection.md, exact trace difference](https://github.com/phi9t/riemann-masullo/blob/ff6de75ef5c9d21bd8a5eef78bfbaba1225520e0/research/prime-insertion/WeightedProjection.md#L54)

Use the positive-exponent bilateral Mellin transform. The flat multiplier of $U^*$ at $z=i\xi$ is
$$
 m(z)=\pi^{-z}\frac{\Gamma(1/4+z/2)}{\Gamma(1/4-z/2)}
       \prod_{p\in S}\frac{1-p^{-1/2+z}}{1-p^{-1/2-z}}.
$$
The multiplier of $U$ is $m(-z)=m(z)^{-1}$. Both are holomorphic and nonvanishing on $|\Re z|<1/2$. On a fixed strip $|\Re z|\le d_0<1/2$, Stirling and the finite Euler factors give $|m(\pm(a+i\xi))|\le e^{C_{d_0}R}\langle\xi\rangle^{|a|}$. For compact smooth input, contour shifting identifies the multiplier for the centered tilt $e^{a(t-u)}$ with the same symbol on $a+i\xi$. For input with two larger exponential tilts in $H^\alpha(\mathbb R)$, approximate on the two smaller tilt lines by a physical truncation and mollification. Translation, smooth cutoffs and mollification are continuous there. The multiplier bound and Plancherel extend the contour identity, with loss at most $|a|$ Sobolev derivatives. Here $H^\alpha$ has Fourier norm $\|\langle\xi\rangle^\alpha\widehat f(\xi)\|_2$.

**Arithmetic column bound.** Set $d=1/2-1/R$. Then
$$
 \|e^{d\,\cdot}h_M\|_2\ll R^{2+C_L/2},
 \qquad
 \|e^{\pm\,\cdot/32}U^*h_M\|_2\le e^{CR}.                       \tag{3}
$$
Indeed, with $q=1/2+z$, the symbol is $e^{zL}\widehat h(z)(1-q)H_M(q)$ in the positive-exponent Mellin convention. Since $M\ge Q$ on this path, Möbius inversion and partial summation give, for $\sigma=\Re q\ge1/4$ on the lines used here,
$$
 H_M(q)=\zeta(q)\prod_{p\mid Q}(1-p^{-q})
       +O\big((1+|q|)2^{\omega(Q)}M^{-\sigma}\big).
$$
The continuum subtraction follows exactly from $\sum_{a\mid Q}\mu(a)/a=d_Q$. On $\Re z=d$, the Euler product costs at most $\exp(\sum_{p\le Y}p^{-1+1/R})\le R^2$, and partial summation bounds $(1-q)\zeta(q)$ polynomially in height uniformly up to $\Re q=1$. On the two fixed interior lines the Euler and Tate products cost $e^{CR}$ times a fixed polynomial in height. Rapid decay of $\widehat h$ proves (3). The positive tilt in its first bound is essential. [research/global-wide-return/WideReturn.md, arithmetic symbols](https://github.com/phi9t/riemann-masullo/blob/ff6de75ef5c9d21bd8a5eef78bfbaba1225520e0/research/global-wide-return/WideReturn.md#L29)

**Localization of the row.** For $u<b-K$ the row vanishes, where $\operatorname{supp}j\subset[-K,K]$. For $u>b+R^2$,
$$
 \|(I-P_s)r_u\|_{W_s}\ll \langle u\rangle^{s/2}e^{CR-c(u-b)}.   \tag{4}
$$
To see this, put $a=1/32$. The centered tilts $e^{\pm a(t-u)}g_u$ are uniformly bounded in $H^{1/4}$ by bounded variation and the explicit polar row. On this strip each of $U,U^*$ costs $e^{CR}$ and at most $a$ Sobolev derivatives. Multiplication by $w^{-1}$ is bounded there on the physical Sobolev spaces. Consequently $Ur_u$ obeys the same tilted bound in $H^{1/4-2a}$, up to $e^{CR}$. Applying $I-B=1_{t<b}+|e_b\rangle\langle e_b|$ gains $e^{-a(u-b)/2}$ on the half-sized strip. For the first term this follows by restriction to $t<b$ and the bounded half-line multiplier on $H^\alpha$, $\alpha<1/2$. For the second, pairing with $e_b$ gains $e^{-a(u-b)}$, and its output tilt costs at most $e^{a(u-b)/2}$.

To justify the admissible approximation, suppose $Bf=f$ and $e^{\pm d_0(t-u)}f\in H^\alpha$ for some $0<\alpha<1/2$ and $d_0>0$. For fixed $0<d'<\min(d_0,\alpha,1/4)$, translate $f$ a distance $h>0$ to the right, truncate at large positive distance and convolve with a smooth approximate identity of radius less than $h/2$. This yields functions in $C_c^\infty((b,\infty))$ converging on both tilt lines $\pm d'$ in $H^\alpha$. Indeed the two tilted translations differ from ordinary translations by constant factors tending to one. Smooth truncation converges by density in $H^\alpha$, and tilted mollifiers converge by continuity of translation there. Choose the three parameters by successive approximation. The approximating $e_b$-moments tend to zero, so subtract a vanishing multiple of a fixed compact smooth generator of $e_b$-moment one before enforcing moment zero. The two tilted multiplier bounds give convergence of the $U^*$ images on the smaller tilt lines in $L^2$ since $\alpha-d'>0$. Those lines dominate the polynomial $W_s$ norm. The native smooth-generator inclusion and closedness put $U^*f$ in $\operatorname{ran}P_s$. Apply this to $f=BUr_u$ and later to each $v_i$. Thus $U^*BUr_u$ is admissible, and the preceding estimate on $(I-B)Ur_u$ bounds the residual. This proves (4). Since $\|c_u\|_{W_s}\ll T^{s/2}e^{CR}$, the integrated far contribution is exponentially small.

**Expansion at the reflected boundary.** It remains to treat $b-K\le u\le b+R^2$, where $|u|\asymp T$. The purpose of expanding the row is to pair it against the polynomially bounded side of (3). Put $N=\lceil R\rceil$. For $0\le i\le N$ use the norms
$$
 \|f\|_{X_i}=\sup_{|a|\le d_i}\|e^{a(t-u)}f(t)\|_{H^{\alpha_i}},
 \qquad d_i=\tfrac12-\frac{1+i/N}{2R},\qquad
 \alpha_i=\tfrac14-\frac{i}{8N}.
$$
The operators $B$ and $I-B$ cost $O(R)$ in these norms. Half-line multiplication is uniformly bounded on the compact range $1/8\le\alpha_i\le1/4$. The tilted polar vector at $b$ has transform proportional to $1/(1/2-a-i\xi)$. In its rank-one bound the row and column carry the factors $e^{-a(b-u)}$ and $e^{a(b-u)}$, whose product equals one, and the remaining tilt denominators have real parts at least $1/(2R)$. In particular $\|g_u\|_{X_0}\ll R$.

For $D_j=U(t-u)^jU^*$, $1\le j\le N-i$, one has
$$
 \|D_j f\|_{X_{i+j}}\le (CR^3)^j\|f\|_{X_i}.                    \tag{5}
$$
Indeed, on centered Mellin transforms $D_j=m^{-1}\partial_z^j(m\,\cdot)$, where $m$ is the symbol of $U^*$. On $|\Re z|\le1/2-1/(4R)$,
$$
 |m'/m|\ll R^2+\log(2+|\Im z|).
$$
Each finite Euler logarithmic derivative costs $O(R)$, and the gamma factors give the height logarithm and $O(R)$ at the edges. Cauchy’s estimate on the ratio $m(z+h)/m(z)$ therefore bounds $|m^{(r)}/m|$ by $r![C(R^2+\log(2+|\Im z|))]^r$. The Sobolev loss $j/(8N)$ absorbs the logarithmic powers. Cauchy’s estimate for the remaining derivatives on the input uses strip loss $j/(2RN)$ and costs at most $(CRN)^\ell$ for $\ell\le j$. Leibniz’s rule gives (5). This calculation cancels the full Tate product before estimating derivatives.

For the Cauchy estimate just used, set $\mathcal M_uf(z)=\int e^{z(t-u)}f(t)dt$. The two endpoint $L^2$ tilts make this scalar integral absolutely convergent and holomorphic on every strictly interior strip by Cauchy–Schwarz, also after multiplication by any fixed power of $t-u$. On a Cauchy circle of radius $j/(4RN)$ around $a+i\xi$, with $|a|\le d_{i+j}$, all real parts lie inside $[-d_i,d_i]$. An imaginary displacement on this circle translates Fourier frequency and costs a bounded factor in the $H^{\alpha_i}$ norm. Minkowski's inequality on the circle and the pointwise Cauchy formula give the input derivative estimate uniformly in $\xi$ in the weighted $L^2$ norm. The ratio estimate for $m$ uses radius $c/(R^2+\log(2+|\xi|))$ inside the larger zero-free strip. The factor $\langle\xi\rangle^{-j/(8N)}$ absorbs $r$ logarithmic factors at cost $(C N r/j)^r$, and $r!\le N^r$ for $r\le j\le N$. This justifies (5) without applying a large absolute bound to the full phase near the strip edge.

Let $a_j=w^{(j)}(u)/(j!w(u))$, so $|a_j|\le(C_s/T)^j$ for $j\ge1$. Recursively set
$$
 v_0=g_u,\qquad H_\ell=\sum_{j=1}^{\ell}a_jD_jv_{\ell-j},
 \qquad v_\ell=-BH_\ell,\qquad z_\ell=(I-B)H_\ell.
$$
By (5), summing over compositions of $\ell$ gives
$$
 \|v_\ell\|_{X_\ell}+\|z_\ell\|_{X_\ell}
 \ll R(C_sR^4/T)^\ell\qquad(1\le\ell\le N).
$$
Write $v=\sum_{0}^{N}v_\ell$, $z_*=\sum_{1}^{N}z_\ell$. Matching coefficients gives the signed identity
$$
 U\frac{w}{w(u)}U^*v=g_u+z_*+E,\qquad
 \|E\|_2\le e^{C_sR}(C_sR^4/T)^{N+1}.                           \tag{6}
$$
For the remainder, Taylor expansion of $w(u+x)/w(u)$ through degree $k-1$ has error at most $(C_s/T)^k|x|^k(1+|x|)^s$. This follows from analyticity on a disk of radius comparable to $T$ near $u$, and the polynomial growth bound outside the disk. Apply it to $U^*v_i$ with $k=N+1-i$. The fixed tilts $\pm1/32$ bound its $k$-th absolute moment in $L^2$, including the extra polynomial weight, by $e^{CR}(C_sN)^{k+O_s(1)}\|v_i\|_{X_i}$. Summation proves (6).

Now $U^*v\in\operatorname{ran}P_s$, while $w^{-1}U^*z_*\perp_{W_s}\operatorname{ran}P_s$ by the native-to-flat inclusion. Thus (6) gives
$$
 (I-P_s)r_u=-w^{-1}U^*z_*+O_{W_s}(\|E\|_2).
$$
Removing the spatial mask from this pairing costs at most $\|z_*\|_2 e^{CR-cT}$ by (3), since the center is at least $T/3$ from $\{\rho\ne1\}$. The remaining pairing is bounded by
$$
 |\langle z_*,h_M(\cdot-u)\rangle|
 \le \|e^{-d(t-u)}z_*\|_2\,\|e^{d\,\cdot}h_M\|_2
 \ll (R^5/T)R^{2+C_L/2}.
$$
The interval of integration has length $O(R^2)$. The error in (6), even multiplied by $T^{s/2}e^{CR}$, is $O(e^{-c_\beta R\log R})$ for $\beta>4$. This proves (1).

**Consequence and scope.** On the stated polynomial path, the flat insertion theorem now gives the same positive-order main term
$$
 (\log p)\sum_{\ell\ge1}p^{-\ell/2}
 \big[h_Q(\ell\log p)+h_Q(-\ell\log p)\big],
 \qquad
 h_Q(t)=\sum_{(n,Q)=1}n^{-1/2}k(t+\log n-L),
$$
with total absolute insertion error $O(R^{-2})$ for $\beta=12+\lceil C_L/2\rceil$. M03 applies on this path to each fixed compact smooth global observer, with bound $O(\exp(CR\log R-c\sqrt T))$. Its quotient trace is $\operatorname{Tr}(P C_\phi A_S P)$. Combining (1) with the [signed comparison](SignedComparison.md) extends its intrinsic local arithmetic-completion formula to this positive-order path. The [Buchstab coefficient](BuchstabTail.md) is unchanged. Control of the narrower global trace remains open. [Flat sharp-probe insertion](https://github.com/phi9t/riemann-masullo/blob/ff6de75ef5c9d21bd8a5eef78bfbaba1225520e0/research/prime-insertion/PrimeInsertion.md#L93) · [Global wide return](https://github.com/phi9t/riemann-masullo/blob/ff6de75ef5c9d21bd8a5eef78bfbaba1225520e0/research/global-wide-return/WideReturn.md#L20)
