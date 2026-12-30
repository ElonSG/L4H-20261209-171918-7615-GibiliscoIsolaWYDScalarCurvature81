# WYD curvature along every two-value spectral family at p=3 and p=3/2

At either of the dual parameters $p=3$ and $p=3/2$, fix any positive integer multiplicities $r,s$. Consider the spectrum with $r$ copies of $1/(r+sx^3)$ and $s$ copies of $x^3/(r+sx^3)$, where $x>0$. Its scalar curvature increases strictly as $x$ increases from zero to one, and decreases strictly as $x$ increases from one. Thus it increases under proportional equalization of the two blocks. This includes arbitrarily large dimension and arbitrarily unequal positive eigenvalues. It establishes the mixing derivative at every unequal pair for a spectrum having exactly two distinct eigenvalues. The conjecture near $p=1$ and for unrestricted spectra remains open.

## Axial formulas

Use the kernel and curvature sum in Gibilisco–Isola, equation (5.1) and Theorem 5.3. Set $a=1/3$, $b=2/3$, and write $v=x^3$,
$$
 D(x)=(1+x)(1+x+x^2),\qquad
 f(v)=\frac{2(1+x+x^2)^2}{9(1+x)}.
$$
This follows by factoring the powers $v^{1/3}-1$ and $v^{2/3}-1$ from the normalized operator-monotone function. With $q(v)=f'(v)/f(v)$ and $L(v)=-1+v q(v)$, logarithmic differentiation gives
$$
 q(v)=\frac{1+5x+3x^2}{3x^2D(x)},\qquad
 L(v)=\frac{-3-5x-x^2}{3D(x)}.
$$
Let $H$ be the cyclic average of $h=h_1-h_2/2+2h_3-h_4$. The axial identities in [the central Hessian calculation](WYDCenter.md) give
$$
\begin{aligned}
 h(v,1,1)&=3\frac{L(v)+1/2}{v-1}
      -\frac12\left(\frac{1-f(v)}{v-1}\right)^2+\frac{L(v)}2,\\
 h(1,1,v)&=\frac{f(v)^2-v}{(v-1)^2}
      -\frac{L(v)^2}{2}+2vL'(v)-v q(v)^2.
\end{aligned}
$$
The primes here are derivatives in $v$; $vL'(v)=x\,d(L(x^3))/dx\,/3$.
Clearing the positive denominators in these identities yields
$$
 3H(1,1,x^3)=2h(x^3,1,1)+h(1,1,x^3)
       =\frac{N(x)}{162xD(x)^2},
$$
where
$$
N(x)=-18-27x-54x^2-45x^3-54x^4-27x^5-18x^6.
$$
The expression extends to $x=1$, where it gives $-1/24$ and hence $H(1,1,1)=-1/72$. By homogeneity and the symmetry of the coefficient list for $N$, one also has
$$
3H(1,x^3,x^3)=\frac{N(x)}{162x^2D(x)^2}.
$$

## Two-block curvature and its derivative

Index triples in the two spectral blocks, counting repeats of numerical values at different indices. For the unnormalized values $1,x^3$ the sum before adding the trace-one constant equals
$$
 -\frac{r^3-r}{72}
 -\frac{s^3-s}{72x^3}
 +3r^2sH(1,1,x^3)+3rs^2H(1,x^3,x^3).
$$
Here the diagonal subtracted in the curvature formula removes one term for each individual index. Restoring trace one multiplies the result by $r+sx^3$, since the sum has degree $-1$. The trace-one additive constant depends on $r+s$ alone. Thus the ratio-dependent curvature equals $W(x)/(648x^3D(x)^2)$, where
$$
\begin{split}
W(x)=(r+sx^3)\bigl(&-9(r^3-r)x^3D(x)^2-9(s^3-s)D(x)^2\\
  &+4r^2s x^2N(x)+4rs^2x N(x)\bigr).
\end{split}
$$
Differentiating shows that the sign of its derivative is the sign of
$$
 xD(x)W'(x)-(3D(x)+2xD'(x))W(x).
$$
The Lean polynomial identity factors this expression as $(1-x)rs$ times
$$
 C_0(x)+(r^2-1)C_1(x)+(s^2-1)C_2(x)+(rs-1)C_3(x).
$$
The four polynomials are defined explicitly in the companion Lean source. All have nonnegative coefficients, and the base polynomial $C_0$ has coefficient 144 at degree one. Thus the bracket is positive for every $x>0$ and every $r,s\ge1$. This conclusion holds without an upper bound on either multiplicity. The two-value comparison follows, including the center by continuity.

At a spectrum with one value smaller than the other, symmetry makes every partial derivative in a block the same. An infinitesimal change along the trace-one two-block curve transfers the same positive amount from the large-value block as it adds to the small-value block. Therefore its strictly positive derivative under equalization is a positive multiple of the mixing derivative for any one pair drawn from the two blocks. Equal pairs have derivative zero by symmetry. This gives the claimed pointwise sign at two-value spectra.

The Lean file verifies the two-block multiplicity identity, the axial rational reduction, the polynomial derivative factorization and its strict derivative sign for all real multiplicities at least one. The above identification with the source curvature follows from the cited axial formulas, smoothness and the trace scaling. [Original source](https://arxiv.org/pdf/math-ph/0407007v2#page=12) · [Lean source](WYDTwoValues.lean)
