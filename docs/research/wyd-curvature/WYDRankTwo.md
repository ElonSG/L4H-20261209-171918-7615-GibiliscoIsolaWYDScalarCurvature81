# Curvature mixing near the rank-two boundary

Fix $1\le p\le\infty$, $p\ne2$, with the logarithmic BKM endpoint understood at $p=1,\infty$. For every $B>1$ there is $\varepsilon>0$ such that a faithful qutrit spectrum $0<\lambda_1\le\lambda_2\le\lambda_3$, $\lambda_3/\lambda_2\le B$, and $\lambda_1/\lambda_2<\varepsilon$ has strictly positive infinitesimal scalar-curvature gain under mixing each unequal pair. At an equal pair that gain is zero by symmetry. The comparability bound allows any two positive limiting eigenvalues. This region follows the rank-two face of the simplex. The separate near-pure region has two small eigenvalues of similar size. [Near-pure sector](WYDBoundary.md) · [Exact Schur gradient](SchurKernel.md)

## Curvature formulas and the decomposition

Put $a=1/p,b=1-a$ and, using symmetry, take $a>b$. When $a,b>0$, let $m=b<1/2$ and $c=a-b>0$. Write $F_n$ for the homogeneous degree $-1$ curvature triple sum with its diagonal subtraction and without the trace-one constant. For three arguments, index counting gives
$$
 F_3(x,y,z)=F_2(x,y)+F_2(x,z)+F_2(y,z)+6H(x,y,z).
$$
This identity includes multiplicities at coincident values. The symmetric $H$ is the cyclic average of the three-variable expression in Gibilisco–Isola's (5.1). The constant difference between $F_3$ and the trace-one scalar curvature drops out of every mixing derivative. [Gibilisco–Isola, (5.1) and Theorem 5.3](https://arxiv.org/pdf/math-ph/0407007v2#page=12) · [Dittmann, Corollary 4](https://arxiv.org/pdf/quant-ph/9906009v1#page=9)

Take positive $X,y,z$ in a fixed compact interval $I$, and set $x=tX$ with $t\downarrow0$. Estimates in this note are in $C^2$ in $X,y,z$ on $I^3$. In particular the derivatives do not differentiate $t$. Physical partial differentiation in the small coordinate is then $t^{-1}\partial_X$. A smooth symmetric error in $y,z$ that is $o(1)$ in $C^2$ has derivative difference $(\partial_y-\partial_z)$ bounded by $o(1)|y-z|$: it vanishes at $y=z$ and one can compare $(y,z)$ to $(z,z)$ inside the compact interval. This observation lets us include arbitrarily close high eigenvalues.

## Two-power WYD exponents in the interior

Let $q=x/y$ and $u=-\log(q)/2$. The two-level formulas in [Qubit.md](Qubit.md) use $X_u=a\coth(au)$, $Y_u=b\coth(bu)$, $G=(X_u-Y_u)/c$, and $P=(X_u+Y_u-\tanh u)/2$. In terms of $q$ these yield
$$
 G=1-\frac{2b}c q^b+o(q^b),\qquad P=O(q^b),\qquad
 \cosh^2 u=\frac{(1+q)^2}{4q},\qquad
 \Phi^2=\frac{(1-q^a)(1-q^b)}{2ab(1+q)}.
$$
The expansions follow by writing $\coth(au)=(1+q^a)/(1-q^a)$ and its $b$-analogue, using $a>b$. On replacing $q$ by $tX/y$, each power $q^e$ is $t^e(X/y)^e$. Thus the indicated little-oh and big-oh bounds hold with two compact derivatives. The exact curvatures satisfy
$$
 4K_r=1-c^2\cosh^2 u(1-G^2),\qquad
 2K_t=2/\Phi^2-2\cosh^2 u\,P^2.
$$
It follows that $4K_r=-cb q^{b-1}+o(q^{b-1})$ and $2K_t=O(1+q^{2b-1})$. Passing from normalized qubit curvature to $F_2(x,y)$ subtracts $3/2$ and divides by $x+y$. In particular
$$
 t^{1-b}F_2(tX,y)\ \,\longrightarrow\ \, -cb X^{b-1}y^{-b}
 \quad\text{in }C^2.
$$
For example, the sign of the LHS at a fixed finite input as the boundary is approached is negative, with coefficient $-cb$ in the one-large-eigenvalue ratio. The term $2K_t$ has smaller order because $2b-1>b-1$.

By homogeneity $H(tX,y,z)=t^{-1}H(X,y/t,z/t)$. The low-high-high bounds prove $H(X,y/t,z/t)=O_{C^2}(t+t^{2b})$. For the small third argument the product of two small-first logarithmic derivatives has order $t^{2b}$; every other term in the cyclic average is bounded by order $t$. Coincidence of $y,z$ was handled by the difference-integral representation. [Two-scale table and collision checks](WYDBoundary.md)

Dividing the full decomposition by the divergent scale gives
$$
 t^{1-b}F_3(tX,y,z)\ \,\longrightarrow\ \, V(X,y,z)=-cbX^{b-1}(y^{-b}+z^{-b})
 \quad\text{in }C^2.
$$
Here $\partial_X V$ is uniformly positive on $I^3$; the scale factor $t^{-1}$ on the physical small derivative dominates each bounded physical large derivative in this normalized expression. Finally, for $y<z$,
$$
 (\partial_y-\partial_z)V=cb^2X^{b-1}(y^{-b-1}-z^{-b-1})\ge C(z-y)
$$
for a fixed positive $C$ on $I^3$, by the mean value theorem. The symmetry observation absorbs the $C^2$ error. This proves all three asserted signs for the fixed interior exponent.

## The logarithmic endpoint

At BKM one has $a=c=1,b=0$ in the warp formula with its limiting meaning. Let $q=tX/y$, $L_y=\log(y/(tX))$, and $L=\log(1/t)$. Then $X_u=(1+q)/(1-q)$, $Y_u=2/L_y$, $\Phi^2=(L_y/2)(1-q)/(1+q)$, and $P=1/L_y+O(q)$. Using $1-G^2=4/L_y-4/L_y^2+O(q)$ in the radial formula and $P^2=L_y^{-2}+O(q/L_y+q^2)$ in the tangential formula gives
$$
 F_2(tX,y)=-\frac1{tX L_y}+\frac1{2tX L_y^2}+O_{C^2}(1).
$$
In this expression the last bounded term includes the trace-one subtraction and the difference between $(x+y)^{-1}$ and $y^{-1}$. All used expansions are rational operations in $q,L_y,L_y^{-1}$, and the displayed errors remain bounded at the two spatial derivative orders because $L_y=L+\log(y/X)$. Thus $tL F_2(tX,y)\to -1/X$. For the high coordinates differentiation gives, with one further derivative at the same order,
$$
 \partial_y F_2(tX,y)=\frac{1}{tX y}\left(L_y^{-2}-L_y^{-3}\right)+O_{C^1}(1).
$$

For the triple, all components of $H(X,y/t,z/t)$ have $C^2$ order $O(t)$ except the term $h_4(y/t,z/t,X)$. Its exact logarithmic factors give
$$
 h_4(y/t,z/t,X)=\frac{1}{X L_yL_z}+O_{C^2}(t/L+t^2),
 \qquad L_z=\log(z/(tX)).
$$
Indeed, differentiating $\log (c(X,y/t))$ in the first variable gives $-1/(X L_y)+t/(y-tX)$. The exceptional term enters $H$ with coefficient $-1/3$, and the scaling to $H(tX,y,z)$ multiplies by $t^{-1}$. Consequently $tL H(tX,y,z)=o_{C^2}(1)$. Meanwhile each of the high-coordinate derivatives has order $O_{C^1}(1+(tL^3)^{-1})$, since differentiating the exceptional term in either high coordinate brings one additional inverse logarithm.

It follows that $tL F_3(tX,y,z)\to-2/X$ in $C^2$. The physical small derivative of this scaled expression is therefore positive of order $t^{-1}$, whereas the high derivatives stay bounded. For comparing the high roots, the sharper derivative estimates yield
$$
  tL^2\,(\partial_y-\partial_z)F_3(tX,y,z)
   = \frac1X\left(\frac1y-\frac1z\right)+E_t(X,y,z),
 \qquad \lVert E_t\rVert_{C^1}\longrightarrow0.
$$
As both sides vanish at equal high roots, the antisymmetric error is bounded by $o(1)|y-z|$. The main term is at least $(z-y)/\max(I)^3$ for $y<z$. This proves the strictly positive sign also at BKM.

To obtain the stated region choose $X=y=1$ after division of the spectrum by its second coordinate, and let $z$ range in $[1,B]$. The estimates apply on a compact interval containing these coordinates in its interior. Take $t=\lambda_1/\lambda_2$. Every point used is in the strictly positive spectral domain. Homogeneity preserves the signs of mixing derivatives on rescaling to trace one. The proof fixes the exponent throughout the rank-two analysis; it gives no parameter-uniform threshold here.
