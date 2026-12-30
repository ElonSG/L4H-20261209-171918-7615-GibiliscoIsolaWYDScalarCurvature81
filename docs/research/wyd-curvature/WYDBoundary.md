# Near-pure spectral sectors and a pointwise curvature-kernel obstruction

For $1\le p\le\infty$, $p\ne2$, all nontrivial two-coordinate mixing derivatives of the three-level scalar curvature are positive in a sector near a pure state. The sector can be chosen independently of $p$, including the two logarithmic parametrizations of BKM. It includes spectra with arbitrarily small positive eigenvalues, provided the two small eigenvalues are sufficiently close in ratio. In the same parameter range, including parameters arbitrarily close to $p=1$ from above, a separately concave kernel obtained by uniformly distributing the diagonal correction over triples is impossible. The full three-level sign outside the proved regions remains open. [Exact derivative and finite witness](SchurKernel.md) · [Gibilisco–Isola, Theorem 5.3 and Conjecture 8.1](https://arxiv.org/pdf/math-ph/0407007v2#page=12)

## Estimates for triples at two scales

Set $a=1/p, b=1-a$, $k=ab$ and $w=2a-1$, and first assume $0<a<1$. Write $c$ for the positive symmetric Morozova–Chentsov kernel and $\ell(x,y)=\partial_x\log c(x,y)$. As in [SchurKernel.md](SchurKernel.md), $h=h_1-h_2/2+2h_3-h_4$ and $H$ is its cyclic average. Take $x,y,z$ in one fixed compact interval $I\subset(0,\infty)$. Put $R=1/t$. For small enough $t>0$, all scaled arguments $x,y,z$ are positive and a large argument $Ry$ is strictly greater than every small argument. The equality of two small or two large arguments is allowed.

For a mixed small-large pair, cancel the factor $(z/t)^{a+b}$ in the numerator of the divided powers. This gives the exact formula
$$
 c(x,Rz)=tK(x,z,t),\qquad
 K(x,z,t)=\frac{(1-(tx/z)^a)(1-(tx/z)^b)}{abz(1-tx/z)^2}.
$$
Here and below an estimated function of the compact coordinates has the same estimate with each spatial derivative through order two. Higher, fixed orders needed before a divided difference obey the same estimates. To see this for $K$, each fractional term is exactly $t^a(x/z)^a$ or $t^b(x/z)^b$, and (1-tx/z$ stays uniformly away from zero on $I^2$. Thus $K$ and $1/K$ are bounded with all fixed orders on $I^2$, and $K=K_0+O(t^m)$, with $m=\min(a,b)>0$, $K_0=1/(abz)$, also with all fixed orders. In particular
$$
 \ell(x,Rz)=\partial_x\log K=O(t^m),\qquad
 \ell(Rz,x)=t\partial_z\log K=O(t).
$$
For two large inputs homogeneity gives $c(Ry,Rz)=t c(y,z)$ and $\ell(Ry,Rz)=t\ell(y,z)$. All-small expressions are smooth on the compact positive set.

Here is a classification of the four components, with representative cyclic orders for each pattern. The estimates hold in $C^2$ on $I^3$, where derivatives are with respect to the **unscaled** coordinates $x,y,z$.

| Arguments of $h$ | $h_1$ | $h_2$ | $h_3$ | $h_4$ |
| --- | --- | --- | --- | --- |
| $(x,y,Rz)$ | $O(1)$ | $O(1)$ | $O(t^m)$ | $O(t)$ |
| $(x,Rz,y)$ | $O(t)$ | $O(1)$ | $O(t)$ | $O(t^m)$ |
| $(Ry,Rz,x)$ | $O(t)$ | $O(t)$ | $O(t^{1+m})$ | $O(t^{2m})$ |
| $(x,Ry,Rz)$ | $O(t)$ | $O(t)$ | $O(t)$ | $O(t)$ |

For completeness, write the first term as $(c(u,v)/(c(u,q)c(v,q))-q)/((u-q)(v-q))$. In the first row it is exactly
$$
 \frac{c(x,y)/(K(x,z,t)K(y,z,t))-tz}{(tx-z)(ty-z)}.
$$
In the second row its numerator is $K(x,z,t)/(c(x,y)K(y,z,t))-y$, which vanishes at $x=y$. Divide that factor by integrating its $x$-derivative and use $Rz-y=t^{-1}(z-ty)$. In the third row the numerator is $t^{-1}c(y,z)/(K(x,y,t)K(x,z,t))-x$ and both gaps are of order $1/t$. In the fourth row the numerator is $t^{-1}[K(x,y,t)/(K(x,z,t)c(y,z))-z]$. The bracket vanishes at $y=z$ because $c(z,z)=1/z$. After division by $y-z$, the two remaining gap factors give the displayed $O(t)$.

In $h_2$, before squaring, the divided difference is $O(t)$, $O(t)$, $O(t^2)$, and $O(t^2)$, respectively. For rows one and three cancel the difference of their first two unscaled coordinates using the divided-difference integral. The product of the three $c$-factors is comparable to $t^2$ for the first two rows and $t^3$ for the last two. In the first row the factor $Rz$ in $h_3$ cancels the $t$ in $\ell(Rz,\cdot)$, leaving $z$ times the divided difference of $\partial_z\log K$. Its leading term $-1/z$ is independent of the small coordinate, so the difference is $O(t^m)$. In the other rows the logarithmic derivatives have bounds $O(t)$ for large first coordinates and $O(t^m)$ for a small first coordinate paired to a large second one. These bounds persist after taking the divided differences in the unscaled coordinates. The same logarithmic derivative bounds give the product estimates for $h_4$. A divided difference across coinciding unscaled coordinates remains bounded with the first two derivatives when its numerator family has bounds with three derivatives. All these estimates use such bounds for the unscaled coordinates. They avoid any lower bound on $|x-y|$ or $|y-z|$ within the equal-scale pair.

For the first row the exact $h_1$ formula above converges with two derivatives to $k^2c(x,y)$. Its $h_2$ tends to zero, because its normalized divided difference $(K(x,z,t)-K(y,z,t))/(x-y)$ is $O(t^m)$. In the second row $h_2$ is
$$
 \frac{(c(x,y)-tK(y,z,t))^2}
 {(tx-z)^2K(x,z,t)c(x,y)K(y,z,t)}.
$$
This has limit $k^2 c(x,y)$ with two derivatives. Hence the first row's $h$-limit is $k^2 c(x,y)$ and the second row's is $-k^2c(x,y)/2$. The other cyclic order swaps $x$ and $y$ in the second row and has the same limit. Their cyclic average cancels. Consequently $H(x,y,Rz)=o_{C^2}(1)$ and $H(x,Ry,Rz)=o_{C^2}(1)$.

At the BKM endpoint $c(x,Rz)=tK(x,z,t)$ instead has
$$
 K(x,z,t)=\frac{L+\log(z/x)}{z-tx},\qquad L=\log(1/t).
$$
On the compact coordinates, $K/L$ and its reciprocal have uniform bounds in every fixed derivative order, $\partial_x\log K=O(1/L)$, and $t\partial_z\log K=O(t)$. All four rows tend to zero in $C^2$. In the last two rows $h_1$ has bounds $O(t^2+t/L^2)$, $O(t)$. Both $h_2$ bounds are $O(t)$ since the single divided differences have order $t^2L$, and the products of three kernel factors have order $t^3L^2$. Their $h_3$ bounds are $O(t/L)$, $O(t)$, and their $h_4$ bounds are $O(L^{-2})$, $O(t)$. In the first row $h_1=O(t+L^{-2})$ and the normalized divided-difference numerator of $h_2$ is $O(1/L)$ after extracting the $L$ factors, so $h_2=O(L^{-2})$. The first row's $h_3$ is $O(1/L)$ by the cancellation in $\partial_z\log K$. In the second row $h_1=O(t)$, $h_2=O(L^{-2})$, $h_3=O(t)$ and $h_4=O(1/L)$. These bounds follow from the same exact numerators after using $K=L(K/L)$.

## A full three-direction sign near a pure state

Let $F_n$ be the triple sum after the diagonal terms cancel, before adding the trace-one constant. In particular
$$
 F_2(x,y)=3H(x,x,y)+3H(x,y,y).
$$
For a spectrum $(tx,ty,z)$, write
$$
 F_3(tx,ty,z)=t^{-1}\bigl(F_2(x,y)+E_t(x,y,z)\bigr).
$$
After rescaling by homogeneity, each of the terms in $E_t$ has either the pattern $H(u,v,Rz)$ or the pattern $H(u,Rz,Rz)$, with $u,v$ chosen from $x,y$. Entries in the original diagonal are canceled exactly, including the all-large diagonal. The preceding estimates give $\|E_t\|_{C^2(I^3)}\to0$ for every fixed parameter under consideration. This also controls derivatives with respect to the large variable after the final rescaling.

Set $r=(y-x)/(x+y)$. The two-dimensional central expansion gives
$$
 F_2(x,y)=\frac{1}{x+y}\left[-\frac{3w^2}{2}-\frac{10w^2}{9}r^2+O(r^4)\right].
$$
The constant inside the brackets subtracts the trace-one constant $3/2$ from the central qubit value $6ab$. The even remainder is smooth with derivative $O(r^3)$. Thus at $x=y=1$ the partial derivatives $F_{2,x},F_{2,y}$ both equal $3w^2/8>0$. For $1\le x<y\le1+\varepsilon$, with a sufficiently small fixed $\varepsilon>0$, the near-center Taylor expansion also yields
$$
 (\partial_x-\partial_y)F_2(x,y)\ge C(y-x)
$$
for some $C>0$, and both single partial derivatives are at least a fixed positive constant. Indeed the derivative difference divided by $y-x$ tends to $(40/9)w^2/(x+y)^3$ as $x\to y$. By symmetry $(\partial_x-\partial_y)E_t$ vanishes at $x=y$. The mean value theorem bounds it in absolute value by $2\|E_t\|_{C^2}|x-y|$. Hence in the three-level problem transfer from the larger small root to the smaller small root has positive derivative, even with an arbitrarily small positive difference between these roots. At equality the derivative is zero by symmetry.

Transfer from the large root to the first small root has derivative
$$
 t^{-2}\bigl(F_{2,x}+E_{t,x}-tE_{t,z}\bigr).
$$
The expression in parentheses is positive uniformly for sufficiently small $t$, and the same reasoning applies to the second small root. These formulas take the physical partial derivatives with $t$ held fixed, so there is no extra derivative from scaling the spectrum. Trace normalization preserves their signs by homogeneity. Every trace-one positive spectrum, up to permutation, satisfying
$$
 0<\lambda_1\le\lambda_2\le(1+\varepsilon)\lambda_1,\qquad
 \lambda_1/\lambda_3<t_0
$$
therefore has positive mixing derivatives for every unequal pair, after choosing $t_0$ small enough and taking $z=1$. This proves a sign sector that reaches the pure boundary through positive spectra. The constants are for the stated fixed parameter.

## One sector for all $1\le p\le\infty$

By the symmetry $a\leftrightarrow b$ it suffices to handle $1/2\le a\le1$ and $0\le b\le1/2$. With $L=\log(1/t)$ and $s=L+\log(z/x)$, put
$$
 J_b(s)=\int_0^s e^{-bv}\,dv,\qquad
 A=\frac{J_b(L)}a,\qquad
 M(x,z,t)=
 \frac{J_b(s)}{J_b(L)}\frac{1-e^{-as}}{z(1-tx/z)^2}.
$$
Then $K=A M$, including $b=0$. The amplitude $A$ is independent of the spatial coordinates and satisfies $c_0\le A\le2L$ for a fixed $c_0>0$ and $L\ge1$. The lower bound uses $\int_0^1e^{-bv}\,dv\ge e^{-1/2}$. Also $J_b(L)\ge L e^{-bL}$. Since $s-L$ is bounded, this gives $J_b(s)/J_b(L)=1+O(1/L)$: integrate $J_b'$ over the interval from $L$ to $s$. Every strictly positive spatial derivative order is also $O(1/L)$, using $J_b^{(j)}(s)=(-b)^{j-1}e^{-bs}$ for $j\ge1$ and bounded derivatives of $\log (z/x)$. The other factors give
$$
 M=\frac1z+O(1/L),\qquad
 \ell(x,Rz)=O(1/L),\qquad \ell(Rz,x)=O(t)
$$
with arbitrarily many fixed spatial derivatives, uniformly in the parameter. The all-small kernel and its reciprocal, with the relevant derivatives, are bounded on a compact positive interval by the positive integral representation of [WYDCenter.md](WYDCenter.md).

Substitute $K=A M$ in the four rows above. In the first row
$$
 h_1=\frac{c(x,y)}{A^2}+O(1/L+t),\qquad
 h_2=O(L^{-2}),\qquad h_3=O(1/L),\qquad h_4=O(t).
$$
The estimate for $h_2$ uses $(M(x,z,t)-M(y,z,t))/(x-y)=O(1/L)$; the two powers of $A$ cancel exactly. In the second row the same cancellation in the ratios of $K$ gives $h_1=O(t)$. Its $h_2$ is $c(x,y)/A^2+O(1/L+t)$, since $tA=O(tL)$, and the terms after expanding the square have respective factors $A^{-2},tA^{-1},t^2$. Its remaining bounds are $h_3=O(t)$ and $h_4=O(1/L)$. In the third row $h_1=O(t A^{-2}+t^2)$. For $h_2$ in each of the last two rows, the divided difference is $O(t^2A)$ and the denominator is comparable to $t^3A^2$, so $h_2=O(t)$ in both. The third row's logarithmic terms give $h_3=O(t/L)$ and $h_4=O(L^{-2})$. In the fourth row they give $h_3,h_4=O(t)$, and the bracket in its $h_1$ formula is $O(1)$ after division by $y-z$, since its $A$ cancels. Thus $h_1=O(t)$ there as well. All these bounds have the same spatial derivative interpretation as above. The common $c(x,y)/A^2$ cancels after cyclic symmetrization, so the mixed error $E_t$ tends to zero in $C^2$ uniformly in $a$.

To prove signs uniformly across $w=2a-1=0$, subtract the Wigner–Yanase case and divide by $w^2$. The curvature difference is smooth after division because the parameter dependence is even, and Wigner–Yanase is constant on a trace-one spectrum. In the rescaled decomposition the normalized error is $(E_{t,w}-E_{t,0})/w^2$. For $|w|\le1/2$, both exponents lie in $[1/4,3/4]$, so the fixed-parameter expressions also converge in $C^2$ after taking up to two $w$-derivatives. In fact the differences from the respective limits are $O(t^{1/4}(1+L^2))$: a parameter derivative of $t^a$ or $t^b$ produces at most one $L$, and all bounded quotient denominators in the scaled formulas stay positive. When a numerator vanishes at a coincidence, it still vanishes after parameter differentiation, so its divided differences obey the same bounds. Taylor's formula in $w$ now bounds the $C^2$ norm of the normalized error by half the supremum of that second $w$-derivative. For $|w|\ge1/2$ use the uniform $C^2$ convergence before dividing. This proves that the normalized error tends to zero uniformly for $|w|\le1$.

Similarly the normalized two-level main term $F_2/w^2$ extends smoothly, since the unnormalized Wigner–Yanase two-level sum $F_2$ is identically zero. Its value and Taylor coefficients displayed above are independent of $w$ after division. Smoothness on the compact parameter interval gives one ratio interval on which both one-coordinate partial derivatives have a common positive lower bound and the mixing derivative divided by $y-x$ has a common positive lower bound. Using the uniform normalized error in the three derivative formulas gives a ratio interval and $t_0$ independent of $p$. For $w\ne0$ multiplication by $w^2$ preserves the strict signs. At $w=0$ the original curvature is constant.

## Failure of a pointwise diagonal correction all the way to $p=1$

For any fixed $p$ in this range put $d=-w^2/8$. Consider the same corrected kernel as in [SchurKernel.md](SchurKernel.md), namely $H_{\mathrm{sep}}=H-(d/27)(1/x+1/y+1/z)$. Fix $x$ in $\{1,2,3\}$ and use the two large inputs $R,2R$. The bound $H(x,R,2R)\to0$ proves that its first-coordinate midpoint defect has limit
$$
 \lim_{R\to\infty}\left(\tfrac12 H_{\mathrm{sep}}(1,R,2R)+
 \tfrac12 H_{\mathrm{sep}}(3,R,2R)-H_{\mathrm{sep}}(2,R,2R)\right)
 =-\frac{d}{27}\left(\frac{1+1/3}{2}-\frac12\right)
 =\frac{w^2}{1296}>0.
$$
For some finite $R>3$ this defect is positive and every input stays strictly positive and pairwise distinct. Thus the sufficient pointwise concavity condition fails for every fixed $1\le p\le\infty$ other than $p=2$. The original finite gradient keeps its full index sum and its own diagonal subtraction. Lean verifies the mixed-kernel scaling identity, the derivative and sign of the leading two-coordinate model, and the positivity of the limiting Jensen defect. The derivative bounds and their applications to the exact curvature are proved above. [Exact Schur gradient](SchurKernel.md) · [Lean source](WYDBoundaryModel.lean)
