# Positive individual qubit curvature derivatives

Let $F_2(x,y)$ be the homogeneous qubit curvature sum, equal to normalized scalar curvature minus the trace-one constant before restoring the trace scale as in [SchurKernel.md](SchurKernel.md). For every positive $x,y$ and every $1\le p\le\infty$, $p\ne2$, both partial derivatives of $F_2$ are strictly positive. After division by $(2/p-1)^2$, this extends strictly through the constant-curvature Wigner–Yanase parameter. Combined with the uniform mixed-scale estimates, it proves the full pairwise mixing sign near a pure qutrit spectrum whenever the two small eigenvalues have any prescribed finite ratio bound. The threshold on the small-to-large ratio is uniform in $p$. [Full qubit comparison](Qubit.md) · [Uniform mixed-scale estimates](WYDBoundary.md)

## Pointwise estimates for the radial deficit

By symmetry let $a=1/p\ge b=1-a$. Write $c=a-b$, $r=\tanh u$, $U=4(1/4-K_r)$, and $B=\Phi^2$ in the notation of the qubit proof. Let $X=a\coth(au)$, $Y=b\coth(bu)$, with $Y=1/u$ if $b=0$, and define $G=(X-Y)/c$ for $c>0$. Then
$$
 U=c^2\cosh^2u(1-G^2),\qquad q=(\log B)'=X+Y-r>0.
$$
Primes in this note indicate derivatives in $u$ except where marked otherwise. The qubit argument gives $0<G<r<1$ and $G'<1-G^2$. It follows that $U'>0$ for $u>0$. In addition $G'=(X'-Y')/c\ge0$. Indeed for $b>0$, differentiation gives $X'=-a^2/\sinh^2(au)$, $Y'=-b^2/\sinh^2(bu)$. The function $s\mapsto \sinh(su)/s$ increases strictly on $s>0$, because at $z>0$, $z\cosh z-\sinh z>0$; its derivative is $z\sinh z>0$ and its value at zero is zero. The conclusion holds for $b=0$ by the limit $\sinh(bu)/b\to u$. In particular, for all positive $u$,
$$
 0<\frac{U'(u)}{U(u)}=2r-\frac{2GG'}{1-G^2}\le 2r<1+r.
$$
Also $q'(u)=X'+Y'-r'<0$, since $X',Y'$ are negative and $r'>0$. Both $B$ and $U/c^2$ extend smoothly to zero, with $B(0)=0$ and $(U/c^2)(0)=1$.

## Parameter endpoints and the center

For exact continuation, use signed $w=2a-1\in[-1,1]$, $a=(1+w)/2$, $b=(1-w)/2$, and $J(z)=z\coth z$. This function has an even analytic extension at zero, $J(z)=1+z^2/3+O(z^4)$. Let $S(z)=\sinh z/z$ with $S(0)=1$, also positive and even analytic. The explicit formulas
$$
 B_w(u)=u^2 C_w(u),\qquad C_w(u)=\frac{S(au)S(bu)}{\cosh u},
 \qquad G_w(u)=\int_{-1/2}^{1/2}J'\bigl(u/2+wuv\bigr)\,dv
$$
extend jointly smoothly in $(w,u)$ across $w=0$, both endpoints $w=\pm1$, and $u=0$. The integral is exactly $[J(au)-J(bu)]/(wu)$ when $w u\ne0$, and gives $G_w(u)=u/3+O(u^3)$ near zero. The formula for $Y$ at $b=0$ is exact because $Y=J(bu)/u=1/u$, and the warp at that endpoint has $S(bu)=1$.

At $w=0$ the integral gives $G=J'(u/2)\in(0,1)$ for $u>0$, by the scaled hyperbolic cotangent derivative bound. Since $X+Y=\coth(u/2)>1$, passing to the Riccati identity gives $G'=1-G(X+Y)<1-G^2$. The center value is again $G(0)=0$, so comparison of $\operatorname{artanh}G$ with $u$ gives $G<r$. The estimate $G'\ge0$ passes through the smooth limit. At the BKM endpoints the same inequalities follow from the limiting kernel, with $Y'= -1/u^2$ on the side $a=1,b=0$ and the symmetric formula on the other side. At every parameter $q'<0$ on $u>0$. Thus the strict comparisons for $U'/U$ extend to the normalized deficit $U/c^2=\cosh^2u(1-G^2)$ at all parameters.

## Controlling the tangential deficit by the same bound

Let
$$
 A(u)=\frac{\int_0^u B'(s)U(s)\,ds}{B(u)}.
$$
The tangential-curvature average implies $A=4(1/4-K_t)$ and $A'=q(U-A)>0$. Since $B'>0$ on the positive half-line and $U$ strictly increases, one has $0<A<U$. To prove the upper bound, fix $u>0$ and set $R=1+\tanh u$. Define
$$
 M(s)=\int_0^s B'(v)U(v)\,dv,
 \qquad N(s)=B(s)U(s)-M(s),\quad 0\le s\le u.
$$
Both start at zero. For $0<s<u$ one has $M'=B'U$, $N'=BU'$, and
$$
 q(u)N'(s)\le q(s)B(s)U'(s)<R B'(s)U(s)=R M'(s).
$$
The first comparison uses $U'>0$ and the decrease of $q$, and the second uses $U'(s)/U(s)<1+\tanh s\le R$. The mean value theorem gives $q(u)N(u)<R M(u)$. After dividing by $B(u)>0$, this is exactly $A'(u)<R A(u)$. The logarithmic derivatives at zero are unnecessary because $M,N$ extend continuously there. For the normalized deficit at $c=0$ the same proof uses $U/c^2$ and the corresponding normalized $A$.

Consequently the curvature deficit $D=3/2-\operatorname{Scal}_2=U+A/2$ satisfies $0<D'_u<(1+r)D$ for $u>0$. With $dr/du=1-r^2$, this gives
$$
 0<(1-r)\frac{dD}{dr}<D\qquad(0<r<1).
$$
At zero $D>0$ and $D'_r=0$ by smooth even extension. To verify that extension for the normalized tangential deficit directly, write $\widehat U=U/w^2$ using its smooth formula above. In the average for $\widehat A=A/w^2$, substitute $s=uv$ and cancel $u^2$:
$$
 \widehat A_w(u)=\frac{\int_0^1 [2v C_w(uv)+u v^2C'_w(uv)]\widehat U_w(uv)\,dv}{C_w(u)}.
$$
The integrand and positive denominator are smooth and even in $u$, and $\widehat A_w(0)=1$. Hence the normalized scalar deficit has value $3/2$ at the center, in agreement with the central Taylor expansion. The strict inequality on the right holds for all $0\le r<1$, for the normalized deficit also at $p=2$.

For $0<x\le y$, let $s=x+y$, $r=(y-x)/s$, and $F_2(x,y)=-D(r)/s$. Direct derivatives are
$$
  \partial_xF_2=\frac{D+(1+r)D'_r}{s^2},\qquad
  \partial_yF_2=\frac{D-(1-r)D'_r}{s^2}.
$$
Both are positive by the preceding bounds. The formula at $x=y$ follows from the smooth even extension. The arguments treat the logarithmic endpoint, and after normalization all inequalities remain valid at the Wigner–Yanase parameter.

For an off-center check take $a=2/3,b=1/3$, $x=1,y=8$. With $u=\log(8)/2$ the explicit hyperbolic formulas give $r=7/9$, $X=10/9$, $Y=1$, $G=1/3$, $q=4/3$, $B=3/4$ and $\cosh^2u=81/32$. Substitution gives $U=1/4$, $K_t=5/24$ and $A=1/6$. The differential equations give $U'=1/3$ and $A'=1/9$, so $D=1/3$, $D'_u=7/18$ and $D'_r=63/64$. Therefore $D-(1-r)D'_r=11/96$ and $\partial_yF_2(1,8)=11/7776>0$, in agreement with the strict bound. Lean verifies the positive scaled hyperbolic difference and the weighted-deficit derivative comparison. [Lean source](WYDQubitPartialModel.lean)

## A qutrit sector for each bounded small-root ratio

Fix $B_0>1$. Consider sorted three-level spectra with $\lambda_2/\lambda_1\le B_0$. For the two-small-root decomposition use $(t x,t y,z)$ with $x,y$ in a fixed compact interval containing $[1,B_0]$, and $z$ near 1. After division by $c^2$, each partial derivative of the two-level main term has a common positive lower bound on the compact parameter and small-root coordinate set, by the result just proved. Its mixing derivative is $2D'_r/s^2$ after using the normalized $D$. For $r>0$ it is strictly positive, and divided by $y-x$ it has the positive Taylor limit $(40/9)/s^3$ at equality. Compactness supplies a common positive lower bound for that quotient as well. The parameter-uniform mixed-scale errors are $o_{C^2}(1)$, so they are absorbed exactly as in [WYDBoundary.md](WYDBoundary.md). Thus for sufficiently small $\lambda_1/\lambda_3$, with a threshold depending only on $B_0$, the three-level scalar curvature has positive infinitesimal mixing derivative at every unequal pair, uniformly for $p\ne2$. This strengthens the near-pure qutrit result; it does not claim bounds for unbounded small-root ratios.
