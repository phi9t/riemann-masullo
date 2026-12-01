# Finite two-gate ledger and the residual that the right-quotient theorem does not bound

This note fixes the operator types, the sign of the local/global comparison, and the placement of the two physical masks. The result in [GrowingRightQuotient.md](GrowingRightQuotient.md) controls the smoothed arithmetic completion on the right spectral quotient. We keep that result separate from the actual annular trace.

## 1. Literal finite-stage identities

Fix the rational principal type and polynomial order $s=3$ (the identities hold for every $s\ge0$). Normalize the two norm-one Haar factors to probability measures. Write $F=L^2(dt)$, $W=L^2(\langle t\rangle^sdt)$, and $H_b=L^2(e^{2b|t|}\langle t\rangle^sdt)$. Let $I_b:H_b\to W$, $J:W\to F$ be same-representative contractive inclusions. The local and global orthogonal projections are **in their own metrics**, not flat-space conjugates.

The upstream actual local factorization at flat order is
$$
 X=R_\rho C_k U_S^* M_\gamma U_S:F\to F,
$$
where $U_S$ is the reflected Tate phase in the chosen rational radial chart, $R_\rho$ the spatial annular multiplier, and $M_\gamma$ the multiplication by the actual reflected frequency profile. In the notation of #7854 these are the two independent radius-law masks, with the convolution to the left of the reflected gate. No commutation of the masks is used here. In the positive-order construction #7884, the actual weighted operator is obtained by the bounded support lift and the order-zero inclusion; the full-band and polar-free projections are then taken on $W$. At the reviewed heads, the exact formulas are in Sec4_CofinalCompressedTraceSharpLimit.lean and Sec4_CofinalPolarTraceLimitOrder.lean, in particular the latter's finite factorization through $A_0,J_c,L_l$. These are reviewed candidate proofs, not assumed merged.

Assume the stated finite-stage nuclearity of $X$, and that its output is supported in a bounded annulus $D$ in log coordinates. Define $E_b:F\to H_b$ by multiplication by $1_D$ followed by the same-representative lift. This map is bounded for the finite stage; $JI_bE_bX=X$. The actual positive-order local operator and its same-representative exponential-weight realization are
$$
 A_W=I_b E_b XJ,\qquad A_b=E_b XJI_b.
$$
These formulas do not claim that the unlocalized reflected gate $U_S^*M_\gamma U_S$ is bounded on $H_b$. The compact output lift occurs **after** both physical masks and the smoothing convolution.

Let $Q_\mathrm{loc}$ be the actual polar-free local band projection in $W$, and $P_b$ the global spectral complement projection in $H_b$; $\Theta_b^\mathrm{pr}=1-P_b$. Write $C^b_k$ for convolution on $H_b$. Rectangular trace cyclicity and idempotence of the projections give the exact identities
$$
 \begin{aligned}
 \operatorname{Tr}_W(Q_\mathrm{loc}A_WQ_\mathrm{loc})
    &=\operatorname{Tr}_{H_b}(E_bXJQ_\mathrm{loc} I_b),\\
 \operatorname{Tr}_{H_b}(P_b A_b P_b)&=\operatorname{Tr}_{H_b}(E_b XJ I_bP_b),\\
 \operatorname{Tr}_{H_b}(A_b)&=\operatorname{Tr}_F(X).
 \end{aligned}
$$
All the products here are trace class by the finite-stage factorization. The third equality uses $JI_bE_bX=X$; it would be invalid without the support assumption.

Therefore the signed local plus global **ungated** spectral trace (the geometric global diagonal has the opposite sign for an identity-avoiding probe) is precisely
$$
\begin{split}
 \operatorname{Tr}_W(Q_\mathrm{loc}A_WQ_\mathrm{loc})+
          \operatorname{Tr}_{H_b}(C^b_kP_b)
 ={}&\operatorname{Tr}_F(X)\\
 &+\operatorname{Tr}_{H_b}\!\big(E_b XJ
       (Q_\mathrm{loc}I_b-I_b(1-P_b))\big)\\
 &+\operatorname{Tr}_{H_b}\!\big((C^b_k-A_b)P_b\big).
\end{split} \tag{G}
$$
Here nuclearity of $C_k^bP_b$ follows from the upstream global projective-kernel theorem. In (G) the first term is the literal raw collector, the second is a typed cross-construction projection defect, and the third is removal of the actual two gates. All three are signed scalars, with the local norm-one Haar normalization matched first. They need not be small separately. This is a finite exact ledger, not a limit theorem. Replacing $Q_\mathrm{loc}$ by the full local band changes exactly the trace against the projection difference; if the polar constraint cuts out one row, that difference is its rank-one projection in $W$. No second polar term is silently discarded.

For a fixed probe and stage, the trace of the local raw operator is independent of which $H_b$ was used for its support lift. However the individual norm estimates on these factors need not be uniform as the stage grows. In particular $\|E_b\|$ can grow as $e^{b\sup_D|t|}\langle\sup_D|t|\rangle^{s/2}$. On a log aperture of size $O(\sqrt Y)$, that possible growth cannot be absorbed by the exponent $-c\sqrt Y/\log Y$ of the right-quotient estimate. It is not legitimate to put the flat reflected gate on the exponential Hilbert space by a similarity with an unbounded inverse.

## 2. What inserting an arithmetic completion actually proves

Use $H=H_{1/2}$, $P=P_+$ of the companion theorem, $B=B_{M,Q,L}$ the ambient finite arithmetic completion, and $B^+=P B|_{E_+}$. The right-moment annihilator is invariant under translations and convolution, so $P B=P B P$ exactly.

For any bounded input map $D:H\to H$ and bounded output multiplier $R:H\to H$,
$$
 P R B D P=P R P B P D P + P R(1-P)B D P. \tag{A}
$$
The first term is trace class and bounded in trace norm by $\|R\|\|D\|\|B^+\|_1$. If $B D P$ is trace class, then the remaining trace is exactly the trace of the second term, with the order of factors unchanged. This applies to $D=1$ or any bounded gate for which the indicated nuclearity is established; it does not assert such nuclearity for arbitrary ambient gates. In particular any bounded gates entirely within $E_+$, even if they fail to commute with $B^+$, are allowed with their norm product. For a spatial cutoff $R$, the last term of (A) is the actual component that a right-quotient norm estimate alone misses.

If a second bounded gate $F_1$ is placed between $R$ and $B$, the corresponding exact three-term identity is
$$
\begin{aligned}
 P R F_1 B D P
 ={}&P R P F_1 P B P D P\\
 &+P R P F_1(1-P)B D P\\
 &+P R(1-P) F_1 B D P.
\end{aligned}
$$
These are algebraic insertions of a projection partition, not a claim that the reflected gate of §12.4 is bounded on the wide metric. The rectangular formula (G) avoids that assumption altogether. If a proposed physical comparison moves its completion past a gate, it must match the gate commutators and the two signed off-diagonal terms to (G), rather than identify the projected blocks.

## 3. Why the off-diagonal cannot simply be dropped

This is an unconditional observation with the genuine right-jet projection, not a hypothetical exterior zero. Fix a known critical-line zero $z=i\gamma$, and a nonzero smooth annular polar-free real source $a$ with theta column $h(t)=e^{t/2}\sum_{n\ne0}a(ne^t)\ne0$. Such an $a$ can be made from two annular bumps of zero total integral with different outer supports. Just below the larger outer radius, the $n=1$ term is the only nonzero term, so $h\ne0$. As a genuine global theta column $P h=0$. Let $r\in E_+$ be the Riesz representative of the selected Mellin moment. It is nonzero everywhere as a weighted row.

Choose a nonnegative smooth compact multiplier $m$, bounded by 1, supported in a sufficiently small interval on which $h$ is nonzero and the phases of $e^{i\gamma t}h(t)$ lie in one open semicircle. Then
$$
 \ell_z(mh)\ne0,\qquad P m(1-P)h=Pmh\ne0 .
$$
In particular this off-diagonal block can be nonzero even for a strictly positive-order, literal log-space multiplication gate. Taking the bounded rank-one operator $B_0 x=\langle r,x\rangle h$ (inner product linear in the second variable), we have $PB_0=0$, but
$$
 \operatorname{Tr}(P m B_0 P)=\langle r,mh\rangle\ne0.
$$
It is thus impossible to bound that ambient gated trace just by $\|P B_0 P\|_1$. This example does not assert that the particular arithmetic $B_{M,Q,L}$ has a surviving boundary trace. It isolates the need for a signed estimate using that operator's actual source structure.

## 4. Remaining proof obligation

The new completion theorem removes the prime-growth factor for an induced quotient operator. Equation (G) supplies the exact residual in the native physical setting. To advance M25, identify the arithmetic completion and its signed continuum return within the projection defect in (G), with the real $S$-local annular masks in their original order. Then prove uniform cancellation with the gate-removal and polar terms on a shared cofinal path. There is not yet a scale-compatible bound for those cross terms. The fixed logarithmic smoothing law in the arithmetic theorem is an auxiliary choice; it is not the very thin physical radius taper of #7884.

Upstream sources: [#7854](https://github.com/mccorvie/riemann-masullo/pull/7854), reviewed head 42c0284b94427aab0a7cf46b8d18ac8df567985d; [#7884](https://github.com/mccorvie/riemann-masullo/pull/7884), reviewed head 64d9855b821c6fe12ee1f357aeaca040637effbd; [#7862](https://github.com/mccorvie/riemann-masullo/pull/7862); [#7353](https://github.com/mccorvie/riemann-masullo/issues/7353); [#5571](https://github.com/mccorvie/riemann-masullo/issues/5571).
