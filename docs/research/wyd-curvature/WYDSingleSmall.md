# Curvature mixing with one small eigenvalue in fixed dimension

Fix an integer $n\ge3$, a finite ratio bound $B>1$, and a WYD parameter $p$ with $1\le p\le\infty$ and $p\ne2$. The endpoints $p=1,\infty$ denote the BKM metric. There exists $\varepsilon=\varepsilon(n,p,B)>0$ such that a strictly positive trace-one spectrum
$$
 0<\lambda_1\le\lambda_2\le\cdots\le\lambda_n,\qquad
 \frac{\lambda_n}{\lambda_2}\le B,\qquad
 \frac{\lambda_1}{\lambda_2}<\varepsilon
$$
has strictly positive infinitesimal scalar-curvature gain under mixing any unequal pair of its entries. For an equal pair the directional derivative is zero by symmetry. At $p=2$ the curvature is constant. For each limiting spectrum with one zero and all its other entries positive, this gives the sign in nearby faithful spectra by choosing $B$ larger than the limiting ratio. [WYD parameters and target](https://arxiv.org/pdf/math-ph/0407007v2#page=13) · [Qutrit case and two-scale estimates](WYDRankTwo.md)

The threshold is for fixed $n,p,B$, with $p$ uniform on compact subsets of $(1,\infty)\setminus\{2\}$ if $n,B$ are fixed. BKM uses a separate logarithmic scale. The near-pure sector instead has one large eigenvalue and $n-1$ small comparable eigenvalues, with a sector uniform in parameter and dimension. The boundary limits have ranks $n-1$ and one respectively. The full positive simplex remains open. [Uniform near-pure sector](WYDAllDimensionsBoundary.md)

## Separating the distinguished index

Let $a=1/p$, $b=1-a$, and let $H$ be the cyclic average of the curvature kernel $h$ in equation (5.1). It is fully symmetric because $h$ is symmetric in its first two arguments. Use $F_n$ for the homogeneous degree $-1$ curvature sum after the repeated-index diagonal is removed. The trace-one scalar curvature adds a dimension-dependent constant. Put $m=n-1$ and distinguish the small entry $x$ from $y=(y_1,\ldots,y_m)$. Then
$$
\begin{split}
 F_n(x,y)&=F_m(y)+3\sum_{i,j=1}^m H(x,y_i,y_j)
                     +3\sum_{i=1}^m H(x,x,y_i)\\
 &=F_m(y)+\sum_{i=1}^m F_2(x,y_i)
                    +6\sum_{1\le i<j\le m}H(x,y_i,y_j).
\end{split}
$$
The triple using the distinguished index three times is canceled by the original diagonal subtraction. The triples with the distinguished index and just one other index give $F_2(x,y_i)=3H(x,x,y_i)+3H(x,y_i,y_i)$. The terms with two distinct other indices occur six times, including when $y_i=y_j$ as numerical values. The first line is the Lean lemma WYDSector.curvatureSum_snoc. The second follows by splitting its ordered-pair sum, checked in WYDSingleSmall.curvatureSum_snoc_pairs. At $n=3$ the formula has three two-index curvatures and the term $6H(x,y_1,y_2)$. [Gibilisco–Isola, Equation (5.1) and Theorem 5.3](https://arxiv.org/pdf/math-ph/0407007v2#page=12) · [Dittmann, Equation (48)](https://arxiv.org/pdf/quant-ph/9906009v1#page=9) · [Lean source](WYDSingleSmall.lean)

Take a compact interval $I=[\ell,U]\subset(0,\infty)$ with $[1,B]$ in its interior. Set $x=tX$ where $X,y_1,\ldots,y_m\in I$ and $t>0$ tends to zero. All $C^j$ norms below bound partial derivatives through order $j$ in $(X,y_1,\ldots,y_m)$, holding $t$ fixed. For $tU<\ell$, the distinguished entry is smaller than every other entry. The two-scale bounds extend through coincidences by the smooth divided-difference representation. Convergence of each term with two spatial derivatives yields convergence of their finite sum with two derivatives at fixed $n$. [Two-scale table](WYDBoundary.md) · [Qubit and triple asymptotics](WYDRankTwo.md)

## Interior parameters

By exchanging $a,b$ if needed, assume $a>b>0$ and put $c=a-b$. The two-eigenvalue asymptotic and triple bound from the three-level case hold on $I$:
$$
 t^{1-b}F_2(tX,Y)\longrightarrow -cbX^{b-1}Y^{-b}\ \text{in }C^2,\qquad
 H(tX,Y,Z)=O_{C^2}(1+t^{2b-1}).
$$
The first follows from the exact radial and tangential qubit formulas, using $(tX/Y)^b$ as the leading power in the radial deficit. The second follows by homogeneity from the low-high-high row of the two-scale table. Thus, for $W_t(X,y)=t^{1-b}F_n(tX,y)$,
$$
 W_t\longrightarrow V(X,y)=-cbX^{b-1}\sum_{i=1}^{m}y_i^{-b}
 \qquad\text{in }C^2(I^{m+1}).
$$
The term $t^{1-b}F_m(y)$ tends to zero by smoothness on the compact positive cube. Each scaled mixed term has order $O_{C^2}(t^{1-b}+t^b)$. Convergence is uniform on the stated compact parameter subsets. There $b$ and $c=1-2b$ are bounded away from zero. The subordinate powers $q^{a-b}$ and $q^b$ in the qubit expansion, with $q=tX/Y$, then tend to zero uniformly. The quotients in the scaled formulas have denominators bounded away from zero after their leading powers of $t$ are factored out. These facts also control the required spatial derivatives because $q^e=t^e(X/Y)^e$.

For a transfer from $y_i$ to $x$, the physical derivative is
$$
 t^{b-2}\bigl(\partial_X W_t-t\partial_{y_i}W_t\bigr).
$$
Here $\partial_X V=cb(1-b)X^{b-2}\sum_j y_j^{-b}$ has a strictly positive lower bound on the cube, and the high-coordinate derivatives stay bounded. On the compact parameter subsets the same lower bound can be chosen uniformly.

For $y_i<y_j$, the limiting gain for mixing the pair is
$$
 (\partial_{y_i}-\partial_{y_j})V
 =cb^2X^{b-1}\bigl(y_i^{-b-1}-y_j^{-b-1}\bigr)
 \ \ge\ cb^2(b+1)U^{-3}(y_j-y_i).
$$
The bound follows by the mean value theorem and $X^{b-1}\ge U^{b-1}$. Put $E_t=W_t-V$. The function is symmetric in the high coordinates, so $(\partial_{y_i}-\partial_{y_j})E_t$ vanishes at $y_i=y_j$. Vary $y_j$ from $y_i$ to its actual value. The error is at most $2\lVert E_t\rVert_{C^2}(y_j-y_i)$ in absolute value. For sufficiently small $t$ this is below the positive linear margin, even for high eigenvalues arbitrarily close to collision. Equal pairs have zero derivative exactly.

## BKM endpoints

Write $L=\log(1/t)$ and $L_i=L+\log(y_i/X)$. The logarithmic qubit calculation gives
$$
 F_2(tX,y_i)=-\frac1{tX L_i}+\frac1{2tX L_i^2}+O_{C^2}(1).
$$
In the triple term, the sole contribution that can be unbounded is the logarithmic product with the small third argument. Its exact leading part is
$$
 H(tX,y_i,y_j)=-\frac1{3tX L_iL_j}+O_{C^2}(1).
$$
In the BKM low-high-high table the product of two small-first logarithmic derivatives is
$$
 X\left(-\frac1{X L_i}+\frac{t}{y_i-tX}\right)
  \left(-\frac1{X L_j}+\frac{t}{y_j-tX}\right)
 =\frac1{X L_iL_j}+O_{C^2}(t/L+t^2).
$$
The factor $-1/(3t)$ comes from the coefficient of $h_4$, cyclic averaging, and homogeneity. All other components are bounded after homogeneity is restored. These formulas are smooth through $y_i=y_j$.

Since $L_i/L\to1$ in $C^2$, the leading small-coordinate limit is
$$
 Z_t(X,y)=tL F_n(tX,y)\longrightarrow -m/X\qquad\text{in }C^2.
$$
The gain for a transfer from $y_i$ to $x$ is $(\partial_X Z_t-t\partial_{y_i}Z_t)/(t^2L)$. Its leading numerator is $m/X^2>0$ uniformly on the cube.

For high-coordinate comparisons, use the finer vector limit
$$
 tL^2\,\partial_{y_i}F_n(tX,y)
    =\frac1{Xy_i}+e_{t,i}(X,y),\qquad \|e_{t,i}\|_{C^1}\longrightarrow0.
$$
The derivative of the corresponding qubit term is $(L_i^{-2}-L_i^{-3})/(tXy_i)+O_{C^1}(1)$. In a mixed triple containing $i$, the derivative of the exceptional contribution is $1/(3tXy_i L_i^2 L_j)$ with bounded $C^1$ remainder. The extra inverse logarithm makes it vanish at the high-coordinate scale. The term $F_m$ contributes zero in the limit by its bounded derivatives.

The vector of errors is permutation-equivariant. Thus $e_{t,i}-e_{t,j}$ vanishes on $y_i=y_j$ and has absolute value at most $2\max_k\|e_{t,k}\|_{C^1}(y_j-y_i)$ for $y_i<y_j$, by varying $y_j$ from $y_i$. The leading gain is $(1/X)(1/y_i-1/y_j)\ge (y_j-y_i)/U^3$, so the error is absorbed for sufficiently small $t$. Lean verifies this uniform margin and the exact counting identity. The asymptotic comparisons are the written proof. [Lean source](WYDSingleSmall.lean)

## Trace normalization

Divide the spectrum by $\lambda_2$. Set $X=1$, $t=\lambda_1/\lambda_2$ and $y_i=\lambda_{i+1}/\lambda_2$. The assumptions put all compact coordinates in $I$ and $t$ below the required threshold. The derivative of the homogeneous $F_n$ has degree $-2$, so common rescaling preserves its sign. Infinitesimal mixing preserves the trace, and the trace-one curvature constant drops out. The resulting strict signs persist along a mixing path insofar as its spectra remain in the proved region.
