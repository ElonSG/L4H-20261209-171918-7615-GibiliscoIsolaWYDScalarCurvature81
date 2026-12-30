# Two-value WYD comparisons in parameter neighborhoods

There is an open parameter interval about each of $p=3$ and $p=3/2$ on which proportional equalization strictly increases the scalar curvature of every positive two-value spectrum. The intervals can be chosen independently of the dimension, the block multiplicities and the eigenvalue ratio. This extends the fixed-parameter comparison in [WYDTwoValues.md](WYDTwoValues.md). The source conjecture requires an interval adjacent to $p=1$. [Gibilisco–Isola, (5.1), Theorem 5.3 and Conjecture 8.1](https://arxiv.org/pdf/math-ph/0407007v2)

Write $a=1-b$ with $b$ in the compact interval $J=[3/10,11/30]$ and use kernel duality to exchange $a,b$ as needed. Let $H$ be the symmetric cyclic average of the curvature kernel. Define $A=H(1,1,1)=-(1-2b)^2/8$, $B(v)=3H(1,1,v)$ and $C(v)=3H(1,v,v)=B(1/v)/v$. The normalized spectrum has $r$ copies of $1/(r+sv)$ and $s$ copies of $v/(r+sv)$. The curvature, up to a constant independent of $v$, equals

$$
(r+sv)[A(r^3-r)+A(s^3-s)/v+r^2sB(v)+rs^2C(v)].
$$

Its derivative divided by $rs$ is $D_0+(r^2-1)D_1+(s^2-1)D_2+(rs-1)D_3$ with

$$
\begin{aligned}
D_0&=(1+v)(B'+C')+B+C,&D_1&=A+B',\\
D_2&=-A/v^2+vC'+C,&D_3&=vB'+B+C'.
\end{aligned}
$$

The coefficients follow by the product rule and comparison of the monomials $1,r^2,s^2,rs$. Their separate positivity gives a bound independent of $r,s$. It suffices to prove positivity on $0<v<1$, since exchanging the blocks replaces $v$ with $1/v$ and reverses the derivative sign.

## Highly unequal values

Use the normalized operator-monotone function

$$
f(v)=ab\frac{(1-v)^2}{(1-v^a)(1-v^b)},\qquad S(v)=v f'(v)/f(v),\qquad E=v\frac{d}{dv}.
$$

For $0<v\le1/2$ there are uniform expansions

$$
f(v)=ab[1+v^b+O(v^{b+1/5})],\quad
S(v)=b v^b+O(v^{b+1/5}),\quad
ES(v)=b^2 v^b+O(v^{b+1/5}).
$$

Each error satisfies the same estimate after applying $E$ once. For $f$ this follows by expanding $(1-v^b)^{-1}=1+v^b+v^{2b}/(1-v^b)$ and observing that $a-b\ge4/15$ and $b\ge3/10$. For $S$ use its exact expression $-2v/(1-v)+a v^a/(1-v^a)+b v^b/(1-v^b)$. Applying $E$ to its rational factors preserves the error powers and bounded factors. These bounds therefore also cover $E^2S$.

In the axial formulas, $L(v)=-1+S(v)$ and $q(v)=S(v)/v$. In $B(v)=2h(v,1,1)+h(1,1,v)$ all terms other than $-S(v)^2/v$ are bounded together with their $E$-derivatives. Since $1-2b\ge4/15$, one obtains

$$
B(v)=-b^2 v^{2b-1}+O(v^{2b-1+1/5}),\qquad
B'(v)=b^2(1-2b)v^{2b-2}+O(v^{2b-2+1/5}).
$$

For the other axial slice put $u=1/v$. The identity $f(u)=u f(v)$ gives $L(u)=-S(v)$, $uq(u)=1-S(v)$ and $uL'(u)=ES(v)$. In $B(u)$ the difference of the two squared fractions is

$$
\frac{f(u)^2-u-(1-f(u))^2}{(u-1)^2}
=\frac{-v-v^2+2vf(v)}{(1-v)^2}=O(v).
$$

This bound also holds after applying $E$. The terms $6(L(u)+1/2)/(u-1)$ and $-u q(u)^2$ are likewise $O(v)$. The term $-L(u)^2/2$ is $O(v^{2b})$. The only terms of order $v^b$ are $L(u)+2uL'(u)=-b(1-2b)v^b+O(v^{b+1/5})$. Consequently

$$
C(v)=-b(1-2b)v^{b-1}+O(v^{b-1+1/5}),\qquad
C'(v)=b(1-2b)(1-b)v^{b-2}+O(v^{b-2+1/5}).
$$

At $b=1/3$ these reproduce $B(v)\sim-v^{-1/3}/9$ and $C(v)\sim-v^{-2/3}/9$ from the fixed rational formulas. For all $b\in J$ the dominant terms in $D_0,D_1,D_2,D_3$, respectively, are $C'$, $B'$, $-A/v^2$, $C'$. For example $v^2(vC'+C)=O(v^{b+1})$ in $D_2$, and $B'/C'=O(v^b)$ in $D_0$. The leading coefficients are bounded away from zero on $J$. Choose $v_0>0$ so that all four $D_i$ are positive on $0<v<v_0$, uniformly in $J$.

## Comparable values

The smooth kernel and homogeneous symmetric extension imply $B(1)=C(1)=3A$, $B'(1)=-A$ and $C'(1)=-2A$. Indeed the sum of all three partial derivatives at $(1,1,1)$ is $-A$, and all three are equal. Each $D_i(1)$ therefore vanishes. The functions $D_i(v)/(1-v)$ extend continuously in $(b,v)$ to $J\times[v_0,1]$, by writing the difference $D_i(v)-D_i(1)$ as an integral of its derivative in $v$.

At $b=1/3$ write $x=v^{1/3}$ and $d(x)=(1+x)(1+x+x^2)$. The four polynomials $P_i$ from the fixed-parameter proof are, in order, the base, left, right and middle polynomials. Differentiating with respect to $v$ instead of $x$ and dividing by $1-v$ identifies each coefficient as

$$
\frac{D_i(v)}{1-v}=\frac{P_i(x)}{1944x^6d(x)^3(1+x+x^2)}.
$$

For this identification, the four multiplicity polynomials $1,r^2-1,s^2-1,rs-1$ are independent. The two expressions agree on all positive integer pairs before taking coefficients. Each $P_i$ has nonnegative coefficients and at least one positive coefficient. Thus all four quotients are positive throughout $[v_0,1]$, including the limit at one. By continuity on the compact ratio interval, they remain positive there for all $b$ in one open interval about $1/3$. Combining with the small-ratio result gives the theorem. Since $b=\min(1/p,1-1/p)$, this gives open neighborhoods of the two dual parameters. Symmetry within each block transfers the positive equalization derivative to the mixing derivative for any unequal pair as in the fixed-parameter argument.
