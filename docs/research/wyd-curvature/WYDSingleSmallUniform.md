# A parameter-uniform threshold near a single small eigenvalue

Fix $n\ge3$ and $B_0>1$. There is one $\varepsilon(n,B_0)>0$ that works for every $1\le p\le\infty$ in the single-small-eigenvalue region
$$
 0<\lambda_1\le\cdots\le\lambda_n,\qquad
 \frac{\lambda_1}{\lambda_2}<\varepsilon(n,B_0),\qquad
 \frac{\lambda_n}{\lambda_2}\le B_0 .
$$
For $p\ne2$ every unequal pair has strictly positive scalar-curvature derivative under mixing, and equal pairs have zero derivative. At $p=2$ the curvature is constant. This gives a uniform parameter threshold for fixed dimension and fixed high-root ratio bound. The earlier near-pure result is a separate sector with one large eigenvalue. [Fixed-parameter result and exact sum](WYDSingleSmall.md) · [Near-pure sector](WYDAllDimensionsBoundary.md)

Keep the notation $x=tX$, $y=(y_1,\ldots,y_m)$, $m=n-1$, and choose a compact interval $I=[\ell,U]\subset(0,\infty)$ with $[1,B_0]$ in its interior. All spatial bounds below are in the variables $(X,y)\in I^{m+1}$, with $t>0$ held fixed when differentiating. The exact decomposition into $F_m$, the $m$ pair sums, and the $6\binom m2$ mixed terms is the same as in the fixed-parameter argument. Symmetry in the $y_i$ always holds before and after rescaling. If a $C^1$ error in the antisymmetric high-root derivative vanishes at $y_i=y_j$, its absolute value is bounded by its $C^1$ norm times $y_j-y_i$ for $y_i<y_j$. This remains valid when other high roots coincide.

By duality take $a=1-b\ge b$, $0\le b\le1/2$, and $w=a-b=1-2b$. Set $L=\log(1/t)$. For a single high coordinate $Y\in I$, let $q=x/Y$, $s=\log(1/q)=L+\log(Y/X)$, and define
$$
 f_\beta(s)=\frac{\beta}{e^{\beta s}-1},\qquad f_0(s)=1/s,\qquad
 C=\frac{(1+q)^2}{4q},\qquad e=\frac{q}{1+q}.
$$
Use $A=f_a(s)$ and $P=f_b(s)$, where $P$ in this note denotes the small-power term alone. The qubit warp has
$$
 B_\Phi=\Phi^2=\frac{(1-q^a)(1-q^b)}{2ab(1+q)},\quad
 X_u=a+2A,\quad Y_u=b+2P,\quad
 \frac{d\log\Phi}{du}=A+P+e,\qquad u=s/2 .
$$
The logarithmic extension at $b=0$ is $B_\Phi=s(1-q)/(2(1+q))$. The radial and tangential formulas give the following exact deficit, where $D=3/2-\operatorname{Scal}_2$ on the trace-one spectrum:
$$
 D=\frac12-\frac2{B_\Phi}+
 C\left[4w(P-A)-4(P-A)^2+2(A+P+e)^2\right].
$$
Indeed $4K_r=1-C[w^2-(X_u-Y_u)^2]$ and $2K_t=2/B_\Phi-2C(A+P+e)^2$, so substituting $X_u-Y_u=w+2(A-P)$ gives the displayed expression. Finally, $F_2(x,Y)=-D/(x+Y)$ and $C/(x+Y)=(1+q)/(4x)$. [Qubit warped metric and curvature](Qubit.md)

At $a=2/3,\ b=1/3,\ q=1/8$ one has $A=2/9,\ P=1/3,\ e=1/9,\ C=81/32,\ B_\Phi=3/4$. The displayed expression gives $D=1/3$. This also follows by directly evaluating $K_r=3/16,\ K_t=5/24$ in the curvature formulas. The Lean module verifies this substitution and the exact polynomial expansions of the deficit. [Lean source](WYDSingleSmallUniform.lean)

## Uniformity at the logarithmic endpoint

Consider $0\le b\le1/4$, so $a\ge3/4$ and $w\ge1/2$. Put
$$
 J_b(s)=\int_0^s e^{-bv}\,dv,\qquad
 P_b(s)=\frac{e^{-bs}}{J_b(s)},\qquad
 R_b(s)=-P_b'(s)=\frac{e^{-bs}}{J_b(s)^2}.
$$
These formulas are exact at $b=0$ as well. For $s\to\infty$, $0<P_b(s)\le1/s$ and $P_b(s)\ge e^{-bs}/s,\ R_b(s)\ge e^{-bs}/s^2$. Since $J_b(L)\ge L e^{-bL}$ and $s-L$ stays in a compact interval,
$$
 \frac{J_b(s)}{J_b(L)}=1+O_{C^2}(1/L)
$$
uniformly. To see the differentiated estimates, $J_b^{(j)}(s)=(-b)^{j-1}e^{-bs}$ for every $j\ge1$. Dividing these derivatives by $J_b(L)$ gives uniform $O(1/L)$ on the given $s$-interval, and composition with $\log(Y/X)$ preserves the bound. Hence
$$
 \frac{P_b(s)}{P_b(L)}
  =(X/Y)^b[1+O_{C^2}(1/L)],\qquad
 \frac{R_b(s)}{R_b(L)}
  =(X/Y)^b[1+O_{C^2}(1/L)].
$$

In the exact deficit, set $A=e=0$ to isolate the terms $4wP-2P^2$ in the bracket. Every term thereby removed has a factor $A=O_{C^2}(t^a)$ or $e=O_{C^2}(t)$. The reciprocal warp is uniformly bounded because, for $s$ large,
$$
 \frac{2}{B_\Phi}=\frac{4a(1+q)}{(1-q^a)J_b(s)}=O_{C^2}(1).
$$
The factors $J_b(s)$ are bounded below uniformly and their logarithmic derivatives have the preceding estimates. The leading bracket terms multiplied by the extra $q$ in $1+q$ contribute $O_{C^2}(1)$ after division by $x$. It follows that
$$
 F_2(tX,Y)=-\frac{wP_b(s)-P_b(s)^2/2}{tX}
             +O_{C^2}(1+t^{a-1}),
 \qquad
 \partial_Y F_2(tX,Y)=\frac{(w-P_b(s))R_b(s)}{tXY}
             +O_{C^1}(1+t^{a-1}).
$$
The first remainder tends to zero after multiplication by $t/P_b(L)$. The differentiated remainder tends to zero after multiplication by $t/R_b(L)$, since $t^a L^2 e^{bL}\le L^2 t^{1/2}$. The resulting pair approximations have leading terms $-w X^{b-1}Y^{-b}$ and $w X^{b-1}Y^{-b-1}$, respectively.

For a mixed triple the only term that can be unbounded is the logarithmic-derivative product with the small third argument, as in the BKM calculation. In the scaled triple $(X,Y/t,Z/t)$, its small-first logarithmic derivative is exactly
$$
 \partial_X\log c(X,Y/t)
   =-\frac{f_a(s_Y)+P_b(s_Y)}{X}+\frac{2t}{Y-tX}.
$$
It follows from the uniform low-high-high table that
$$
 H(tX,Y,Z)=
 -\frac{P_b(s_Y)P_b(s_Z)}{3tX}+O_{C^2}(1+t^{a-1}).
$$
Here all other components of the scaled triple are $O_{C^2}(t)$. For the exceptional product, the remainder has a factor $O_{C^2}(t^a+t)$ before division by $t$, since the other factor is bounded. After $Y$-differentiation the leading product has a factor $R_b(s_Y)P_b(s_Z)$, and likewise for $Z$. The mixed term and its high derivatives therefore vanish on their respective normalized scales, because $P_b(L)\le 1/L$. The smooth block $F_m$ vanishes under either scaling, since $t/P_b(L)\le L t^{3/4}$ and $t/R_b(L)\le L^2 t^{3/4}$. [Uniform mixed-triple estimates](WYDBoundary.md)

Consequently, uniformly in $b\in[0,1/4]$, the small-coordinate model and high gradient are
$$
 \frac{t}{P_b(L)}F_n(tX,y)
     =-w X^{b-1}\sum_i y_i^{-b}+o_{C^2}(1),
 \qquad
 \frac{t}{R_b(L)}\partial_{y_i} F_n(tX,y)
     =w X^{b-1}y_i^{-b-1}+o_{C^1}(1).
$$
The first model has a common strictly positive $X$-derivative, while multiplication by $t$ suppresses its bounded high derivatives in the physical small transfer. For a high-coordinate pair, subtract two components of the second model. Since $w\ge1/2$ and $0\le b\le1/4$, their difference dominates a common positive multiple of $y_j-y_i$ for $y_i<y_j$. Absorb the equivariant error with the coincidence estimate. This supplies one threshold uniform up to and including BKM.

## Uniformity at Wigner–Yanase

Now suppose $0\le w\le1/4$, so $a,b\in[3/8,5/8]$. For $w>0$ define
$$
 T_w(s)=\frac{f_b(s)-f_a(s)}{w}
       =\frac1w\int_b^a-\partial_\beta f_\beta(s)\,d\beta ,
$$
and at $w=0$ take the integrand at $\beta=1/2$. The exact parameter derivative is
$$
 -\partial_\beta f_\beta(s)
   =\frac{\beta s e^{-\beta s}}{(1-e^{-\beta s})^2}
      -\frac{e^{-\beta s}}{1-e^{-\beta s}}.
$$
For $s=L+\log(Y/X)$ this equals $\beta Le^{-\beta L}(X/Y)^\beta$ times $1+O_{C^2}(1/L)$, uniformly in $\beta$ and the compact coordinates. All denominators $1-e^{-\beta s}$ approach one with the same derivative bounds. Define $M_w(L)$ as the average of $\beta L e^{-\beta L}$ on $[b,a]$, taking the single value at $w=0$, and let $\mu_{w,L}$ be the probability measure with weights proportional to $\beta L e^{-\beta L}$ on that interval, or the point mass at $1/2$. Then
$$
 M_w(L)\ge(3/8)L t^{5/8},
 \qquad
 \frac{T_w(s)}{M_w(L)}
    =\int (X/Y)^\beta\,d\mu_{w,L}(\beta)+O_{C^2}(1/L).
$$

The deficit is even in signed $w$. Its radial term with the factor $4w(P-A)$ equals $4w^2T_w(s)$. All terms remaining after this contribution is removed sum to zero at $w=0$, because the Wigner–Yanase qubit deficit vanishes. For the quadratic terms in the exact bracket, two $w$-derivatives cost at most a factor $O(1+L^2)$ and leave the size $O_{C^2}(t^{3/4})$, because each $f_\beta(s)$ or $e$ has size $O_{C^2}(t^{3/8})$ on this parameter interval. The term $1/2-2/B_\Phi$ is bounded with these derivatives. By Taylor's formula, after division by $w^2$ and passage to $F_2$, the contribution other than $-(1+q)T_w(s)/(tX)$ is
$$
 O_{C^2}\left(1+t^{-1/4}(1+L^2)\right).
$$
Thus
$$
 \frac{t}{M_w(L)}\frac{F_2(tX,Y)}{w^2}
   =-\frac1X\int (X/Y)^\beta\,d\mu_{w,L}(\beta)+o_{C^2}(1)
$$
uniformly, where division at zero means smooth continuation.

Use $\widehat H_w=(H_w-H_0)/w^2$ for mixed triples. On compact perturbed coordinates, the low-high-high estimates hold with up to two $w$-derivatives. Each such derivative of $q^\beta$ costs at most one factor $L$, the scaled-kernel denominators are uniformly bounded away from zero, and coincident-variable divided differences use the same bounded integral formulas after parameter differentiation. The exceptional $h_4$ factor is quadratic in two small-first logarithmic derivatives and hence has scale $t^{3/4}$ before homogeneity is restored. Every other component has scale at most $O(t)$ with the logarithmic losses. Taylor division therefore gives
$$
 \widehat H_w(tX,Y,Z)
    =O_{C^2}\left(1+t^{-1/4}(1+L^2)\right).
$$
The normalized smooth block $F_m/w^2$ is uniformly bounded in $C^2$. The exact decomposition may use $\widehat H_w$, because the Wigner–Yanase $F_n$ vanishes for every positive spectrum before restoring its trace-one constant. Thus the normalized sum has model
$$
 \frac{t}{M_w(L)}\frac{F_n(tX,y)}{w^2}
     =-\sum_i\int X^{\beta-1}y_i^{-\beta}\,d\mu_{w,L}(\beta)+o_{C^2}(1),
$$
uniformly on the compact coordinates. The model can vary with $t,w$, but every component exponent belongs to $[3/8,5/8]$. Each model has a common positive lower bound on its $X$-derivative and bounded high derivatives. The difference of its high derivatives for $y_i<y_j$ is at least a common positive multiple of $y_j-y_i$, by the mean value theorem for each $\beta$; this persists upon integration against the probability measure. The symmetric $C^2$ error is absorbed as before. Thus one threshold works through the normalized Wigner–Yanase parameter, and the original curvature is constant at the center value $w=0$.

The remaining parameters $1/4\le b\le3/8$ lie in the fixed-parameter proof's compact interior range. Take the minimum of its uniform threshold and the two endpoint thresholds, also restricting $tU<\ell$. Finally set $X=1$, $t=\lambda_1/\lambda_2$ and $y_i=\lambda_{i+1}/\lambda_2$ after a common positive rescaling. Homogeneity preserves the derivative signs, which are taken along trace-preserving transfers on the original spectrum. This proves the stated parameter-uniform sector. The estimates sum a fixed number of terms, allowing dependence on $n$ and $B_0$.

Lean verifies the deficit identities, the BKM separation into a leading expression and a remainder, the lower margin for each exponent in the parameter average, and the exact deficit at eigenvalue ratio one eighth. The written proof supplies the asymptotic estimates and applies them to the full spectral sum. [Lean source](WYDSingleSmallUniform.lean)

Lean verifies the pointwise high-coordinate margin $\beta(\beta+1)U^{-3}(y_j-y_i)$ for each exponent in the average. The parameter-uniform derivative estimates and the use of that margin under integration are the written argument above. [Lean source](WYDSingleSmallUniform.lean)
