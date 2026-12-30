# Two-value comparisons at and near the logarithmic metric

There is an $\varepsilon>0$ such that for every $1\le p<1+\varepsilon$, proportional equalization strictly increases Wigner–Yanase–Dyson scalar curvature for any positive two-value spectrum, in any dimension. The endpoint $p=1$ is the Bogoliubov–Kubo–Mori metric. The same strict sign holds for the infinitesimal transfer between any unequal pair of eigenvalues at such a spectrum. The parameter interval is independent of the multiplicities and of their positive spectral ratio. This treats the two-value restriction along proportional equalization in the parameter range of Conjecture 8.1. [Gibilisco–Isola, Theorem 5.3 and Conjecture 8.1](https://arxiv.org/pdf/math-ph/0407007v2#page=12) · [Dittmann, Corollary 4 and Theorem 3](https://arxiv.org/pdf/quant-ph/9906009v1#page=9)

Let $0<v<1$ be the ratio of the smaller value to the larger and let $r,s$ be the respective multiplicities of the larger and smaller values. For the symmetric cyclic mean of the curvature kernel use

$$
A=H(1,1,1)=-1/8,\qquad B(v)=3H(1,1,v),\qquad C(v)=3H(1,v,v).
$$

The normalized spectrum has $r$ copies of $1/(r+sv)$ and $s$ copies of $v/(r+sv)$. With the additive dimension term omitted, its curvature is

$$
(r+sv)[A(r^3-r)+A(s^3-s)/v+r^2sB(v)+rs^2C(v)].
$$

The derivative is $rs[D_0+(r^2-1)D_1+(s^2-1)D_2+(rs-1)D_3]$, where

$$
\begin{aligned}
D_0&=(1+v)(B'+C')+B+C,&D_1&=A+B',\\
D_2&=-A/v^2+vC'+C,&D_3&=vB'+B+C'.
\end{aligned}
$$

These identities follow from the exact diagonal subtraction and differentiating the trace normalization. The proof of the parameter-neighborhood result gives the same formulas and the transfer to individual pairs. The transformation $v\mapsto v^{-1}$ interchanges the two blocks, so the comparison on $0<v<1$ suffices. [Two-block decomposition](WYDTwoValueNeighborhood.md)

## Rational reduction with one logarithm

Write $x=-\log v>0$ and $T=1-v$, $U=xT$, $R=T-vx$, $Q=T^2-vx^2$. The logarithmic operator-monotone function is $f(v)=T/x$. For $S=v f'(v)/f(v)$ one has

$$
 S=R/U,\qquad v S'(v)=Q/U^2.
$$

In the axial formulas for $B(v)=2h(v,1,1)+h(1,1,v)$ use $L(v)=-1+S$ and $q(v)=S/v$. For the other slice use the identities $C(v)=B(1/v)/v$, $f(1/v)=f(v)/v$, $L(1/v)=-S$ and $(1/v)L'(1/v)=v S'(v)$. The denominators of both $B(v)$ and $C(v)$ may then be chosen as $2vU^2$. Writing $b,c$ for their numerators and $M=6vx^2T-12vxR+4vxT-2vx^2(1+v)$, the formulas are

$$
\begin{aligned}
b&=M-2vU^2+2vRU-v(R-U)^2+4vQ-2R^2,\\
c&=M-2RU-R^2+4Q-2v(U-R)^2.
\end{aligned}
$$

For example, the axial quotient terms in $B$ combine to $3/T-6S/T-[(1-f)^2-f^2+v]/T^2$. This gives $M$ after multiplication by $2vU^2$. For $C$ the same numerator follows from the reciprocal identities. The remaining terms are linear or quadratic in $S$ together with $vS'$.

Regard $v,x$ as independent formal variables and let $E=v\partial_v-\partial_x$. This agrees with $v\,d/dv$ when $x=-\log v$. Set

$$
\delta P=(EP-P)U+2P(T+vx).
$$

As $EU=-T-vx$, the derivatives $B',C'$ have numerators $\delta b,\delta c$ over the common positive denominator $2v^2U^3$. Multiplying each $D_i$ by $8v^2U^3$ therefore yields

$$
\begin{aligned}
N_0&=4[(1+v)(\delta b+\delta c)+vU(b+c)],\\
N_1&=4\delta b-v^2U^3,\\
N_2&=U^3+4[v\delta c+vUc],\\
N_3&=4[v\delta b+vUb+\delta c].
\end{aligned}
$$

The highest power of $v$ in each is at most five. After multiplying by $v^{-5}$ the result is a sum of degree-at-most-three polynomials in $x$ times $\exp(jx)$ for integers $0\le j\le5$. The companion lists the four exact exponential polynomials. The Rust symbolic calculation derives their integer entries by polynomial arithmetic with $v,x$ independent. [Axial curvature identities](WYDCenter.md)

## One positive series for each margin

For a term $e^{jx}(a+bx+cx^2+dx^3)$, the coefficient at degree $n$, multiplied by $n!$, is

$$
a j^n +bn j^{n-1}+cn(n-1)j^{n-2}+dn(n-1)(n-2)j^{n-3}.
$$

A term with falling factorial zero contributes zero, even at $j=0$ or $n<3$. In each of the four sums, the scaled coefficients at degrees zero to six vanish. At degree seven they are respectively $22400,8120,8120,16240$. Each is positive at every degree from seven through 99. The Lean source verifies this finite statement by exact integer evaluation.

For $n\ge100$, the contributions from rates $j\le4$ have absolute value at most $1000 n^3 4^n$. The sum of the absolute values of their coefficient entries is at most $1000$, and the bound for every monomial without its entry is $n^3 4^n$. At rate five the four contributions are respectively

$$
\begin{aligned}
&5^{n-2}[8n(n-1)-60n+200],\\
&5^{n-1}(8n-80),\\
&5^{n-3}n(n-1)(n-2),\\
&5^{n-2}[8n(n-1)-100n+600].
\end{aligned}
$$

Each is at least $8\cdot 5^n$ for $n\ge100$. For the first and fourth rows use $n-1\ge99$ directly. For the second row use $8n-80\ge720$. For the third row $n(n-1)(n-2)\ge100\cdot99\cdot98>1000$. The bound $1000 n^3 4^n<8\cdot5^n$ holds at $n=100$ and propagates since $n+1\le101n/100$ and $4(101/100)^3<5$. Thus all four remaining tails are strictly positive.

The exponential power series converge absolutely at every real input, so the finite linear combinations have the coefficient series above. For $x>0$ every summand is nonnegative and the degree-seven one is positive. Hence $N_i>0$, each $D_i>0$, and the exact curvature derivative is positive. Symmetry within the blocks identifies its sign with that of a transfer at any unequal pair, and the central ratio follows by smoothness. This proves the two-value logarithmic comparison.

## A parameter interval reaching the endpoint

Take $b=1-1/p\in[0,1/4]$, $a=1-b$, $A=-(1-2b)^2/8$ and return to the general WYD axial formulas. For $x=-\log v$ put

$$
J_b(x)=\int_0^x e^{-bt}\,dt,\qquad P=\frac{e^{-bx}}{J_b(x)},\qquad R_*=(b+P)P.
$$

Here $P=1/x$ at $b=0$, and in all cases $v^b/x\le P\le1/x$. With $E=v\,d/dv$ one has $EP=R_*$ and $ER_*=(b+2P)R_*$. Also

$$
f(v)=\frac{a(1-v)^2}{(1-v^a)J_b(x)},\qquad
S(v)=P+\frac{av^a}{1-v^a}-\frac{2v}{1-v}.
$$

As $v\downarrow0$ the factor $f$ is uniformly bounded with its first two $E$-derivatives, since $J_b(x)$ is bounded below and its first two $x$-derivatives are bounded. The error in $S=P+O(v^a+v)$ retains its order after two $E$-derivatives, by differentiating the two rational terms. All bounds below are uniform in $0\le b\le1/4$.

For $B$ the only potentially unbounded axial term is $-S^2/v$. The other terms and their first $E$-derivatives stay bounded. Since $P^2/v\ge v^{2b-1}/x^2$ and $(v^a+v)/P\le x(v^{a-b}+v^{1-b})$, the two leading formulas are

$$
B=-\frac{P^2}{v}[1+o(1)],\qquad
B'=\frac{P^2}{v^2}[1-2b+o(1)].
$$

In the second identity, differentiating the leading term gives the factor $1-2R_*/P=1-2b-2P$. The relative error is bounded by a constant times $x^2v^{1-2b}+xv^{a-b}$ and its square, which tend uniformly to zero.

For $C(v)=B(1/v)/v$, the reciprocal axial formulas show

$$
vC=-P+2R_*+O(P^2+v^a+v).
$$

The error has the same bound after applying $E$ once. To check this, the squared fractions combine to $[2vf(v)-v-v^2]/(1-v)^2$, which is $O(v)$. The other terms besides $-S+2ES$ are $O(v+S^2)$. Since $P\le1/x$ and $v^a/P\le xv^{a-b}$, the error divided by $P$ tends uniformly to zero. Using $C'=v^{-2}[E(vC)-vC]$ gives

$$
C'=\frac{P}{v^2}[(1-b)(1-2b)+o(1)].
$$

Indeed $P-3R_*+2ER_*$ divided by $P$ tends uniformly to $1-3b+2b^2$. The uniform estimates also give $vC'+C=O(P/v)$ and $B+vB'=O(P^2/v)$. Consequently $D_0,D_1,D_2,D_3$ have positive leading terms $C',B',-A/v^2,C'$ respectively. This supplies one small-ratio threshold $v_0>0$ for all $b\in[0,1/4]$.

For $v\in[v_0,1]$ the functions $D_i/(1-v)$ extend continuously in $b,v$ to the whole compact rectangle. At $v=1$ every $D_i$ vanishes by $B(1)=C(1)=3A$, $B'(1)=-A$ and $C'(1)=-2A$. The normalized divided-power kernel is jointly smooth at $b=0$ and at equal arguments, using its integral form. At $b=0$, the series just proved have strictly positive $D_i/(1-v)$ on $[v_0,1)$, and the limits at $1$ are their positive degree-seven coefficients divided by $8\cdot7!$, since $U=x(1-e^{-x})$. Continuity and compactness give $b_0>0$ for which all four remain positive on the rectangle with $0\le b<b_0$. Combining both ratio regimes proves the claimed interval with $\varepsilon=b_0/(1-b_0)$.

The result applies at every spectrum having two positive distinct values. For comparisons between general spectra, a mixing path can leave this class, and the full frozen conjecture remains open.

## Literature and verification scope

Dittmann reduces general BKM monotonicity to concavity of a symmetric kernel. Andai treats related sufficient conditions and the real and complex versions. Miller's Section V addresses faithful Gaussian states and treats finite-dimensional BKM monotonicity beyond the qubit as open. The bounds above concern the finite-dimensional, two-value spectral family using the original trace-one curvature. The Lean development verifies the exact coefficient signs. The axial reduction, positive-series implication and parameter-uniform analytic estimates are given in the written proof. [Dittmann, Section VI](https://arxiv.org/pdf/quant-ph/9906009v1#page=15) · [Andai, Sections 4 and 5](https://arxiv.org/pdf/math-ph/0310064v1) · [Miller, Section V](https://arxiv.org/pdf/2404.09600v2#page=10)
