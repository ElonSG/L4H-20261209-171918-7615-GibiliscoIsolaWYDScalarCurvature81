# A two-coordinate criterion for the full WYD curvature sum

Let $a=1/p$, $b=1-a$, and $w=2a-1$ in Gibilisco–Isola's convention. Use the smooth positive-domain extension of the normalized Wigner–Yanase–Dyson kernel. Write $h=h_1-h_2/2+2h_3-h_4$, and define
$$
 H(x,y,z)=\tfrac13\bigl(h(x,y,z)+h(y,z,x)+h(z,x,y)\bigr),
 \qquad d=h(1,1,1)=-w^2/8.
$$
The first two arguments of $h$ are symmetric, hence $H$ is fully symmetric. The curvature differs from
$$
 F(\lambda)=\sum_{i,j,k=1}^n H(\lambda_i,\lambda_j,\lambda_k)
               -d\sum_{i=1}^n\frac1{\lambda_i}
$$
by the trace-one constant $(n^2-1)(n^2-2)/4$. All sums count **indices**, so repeated numerical values carry their full multiplicities. The formula defines a smooth extension from the open simplex to the whole positive orthant. [Gibilisco–Isola, equations (5.1) and Theorem 5.3](https://arxiv.org/pdf/math-ph/0407007v2#page=12) · [Dittmann, equations (41)–(44)](https://arxiv.org/pdf/quant-ph/9906009v1#page=8) · [Computation of d](WYDCenter.md)

For distinct indices with eigenvalues $0<x<y$, vary them as $(x+t,y-t)$. At $t=0$ the derivative is
$$
 \boxed{\quad
 3\sum_{i,j=1}^n \bigl[\partial_1 H(x,\lambda_i,\lambda_j)
                  -\partial_1 H(y,\lambda_i,\lambda_j)\bigr]
 +d\left(\frac1{x^2}-\frac1{y^2}\right).\quad}
$$
In fact each differentiated triple contributes once for each occurrence of the chosen index, and symmetry makes the three position sums equal. The diagonal term contributes the final expression by differentiating $-d/x-d/y$. It is nonpositive. Schur monotonicity on the full positive trace-one simplex in the source's convention is equivalent to nonnegativity of the boxed quantity on all positive spectra and all such pairs. Necessity follows from the derivative along the mixing path. For sufficiency, integrate along the path up to equality of the two entries, and use the representation of majorization by a finite sequence of two-coordinate mixes and permutations. If the two chosen eigenvalues coincide, the displayed derivative is zero. Other repeated eigenvalues do not affect the identity. [Gibilisco–Isola, Definitions 2.3–2.4; Dittmann, Theorem 3](https://arxiv.org/pdf/math-ph/0407007v2#page=3) · [Dittmann's two-coordinate reduction](https://arxiv.org/pdf/quant-ph/9906009v1#page=17)

A useful grouping keeps the correction canceled exactly where its indices would be all equal. Denote all the other spectral entries by $\xi_1,\ldots,\xi_{n-2}$ and write $H_1=\partial_1 H$. Equivalently one third of the derivative is
$$
\begin{split}
 &2H_1(x,x,y)-H_1(y,x,x)-2H_1(y,x,y)+H_1(x,y,y)\\
 &+2\sum_i \bigl[H_1(x,x,\xi_i)-H_1(y,y,\xi_i)
                 +H_1(x,y,\xi_i)-H_1(y,x,\xi_i)\bigr]\\
 &+\sum_{i,j}\bigl[H_1(x,\xi_i,\xi_j)-H_1(y,\xi_i,\xi_j)\bigr].
\end{split}
$$
Dittmann used this grouping for the BKM metric and proposed concavity of its ordinary symmetric kernel as a sufficient condition. In the last bracket of the proof on page 18, the printed second summand omits the prime. The preceding displayed sum and direct differentiation give the expression above. The same grouping applies to every admissible WYD kernel with its smooth positive-domain extension. Its first line is the qubit mixing derivative divided by three, before trace normalization. The qubit proof gives that line positive for $x<y$ and $a\ne1/2$, by $-1$ homogeneity and the constancy of the pair sum along the transfer. In dimension three there is one remaining $\xi$, so both new terms only involve the same third eigenvalue. [Dittmann, Lemma 4, equations (62)–(65), and Theorem 3](https://arxiv.org/pdf/quant-ph/9906009v1#page=17) · [Printed derivative](https://arxiv.org/pdf/quant-ph/9906009v1#page=18) · [Qubit proof](Qubit.md)

## An exact obstruction to distributing the diagonal correction

A stronger sufficient condition for every $n\ge3$ would be separate concavity in the first argument of
$$
 H_{\mathrm{sep}}(x,y,z)=H(x,y,z)-\frac d{27}\left(\frac1x+\frac1y+\frac1z\right).
$$
Indeed this condition yields $H_1(x,u,v)-H_1(y,u,v)\ge -d(1/x^2-1/y^2)/27$ for $x<y$. The entire gradient is then at least $d(1-n^2/9)(1/x^2-1/y^2)\ge0$. The coefficient is chosen to pay the full diagonal subtraction at $n=3$, the smallest dimension still in question.

This condition fails at the fixed parameter $a=1/3$, equivalently $p=3$ or the dual $p=3/2$. Take $x_-=27/64$, $x_0=1$, $x_+=125/64$, with $y=8$ and $z=343$. The weights $61/98,37/98$ satisfy $(61/98)x_-+(37/98)x_+=x_0$. The Jensen defect violates concavity in the following strict interval:
$$
 \frac{28}{10^6}
 <\frac{61}{98}H_{\mathrm{sep}}(x_-,8,343)
 +\frac{37}{98}H_{\mathrm{sep}}(x_+,8,343)-H_{\mathrm{sep}}(1,8,343)
 <\frac{29}{10^6}.
$$
Every evaluation uses positive pairwise distinct inputs. All cube roots are rational. With $X=x^{1/3},Y=y^{1/3}$, the kernel and logarithmic derivative simplify to
$$
 c(x,y)=\frac{(9/2)(X+Y)}{(X^2+XY+Y^2)^2},\qquad
 \partial_x\log c(x,y)=\frac1{3X^2}\left[\frac1{X+Y}-\frac{2(2X+Y)}{X^2+XY+Y^2}\right].
$$
The first equality follows by canceling the $(X-Y)^2$ in the quotient of divided powers. For the second use the logarithmic derivative of the first equality and $dX/dx=1/(3X^2)$. For this exponent $d=-1/72$, so $-d/27=1/1944$. The Lean module computes the Jensen defect with rational arithmetic and verifies the factorization and weights. It uses the off-diagonal formulas directly, so the witness involves no choice of removable extensions. [Lean certificate](WYDKernelBarrier.lean)

All three spectral arguments can be scaled by the same positive constant without changing the sign, since the entire corrected kernel is homogeneous of degree $-1$. This Jensen test is in the positive orthant, with two coordinates fixed and the trace varying. The original curvature gradient includes the other spectral terms in the exact decomposition. Its sign and the existence of a parameter interval with endpoint $p=1$ remain open. The uncorrected BKM kernel inequality considered by Dittmann has different terms. Andai reports that an alternative grouping of six BKM terms can also fail at extreme ratios. The formulas defining that grouping in his equation (13) and page 15 contain no separable diagonal correction. [Andai, equation (13) and p. 15](https://arxiv.org/pdf/math-ph/0310064v1#page=15)
