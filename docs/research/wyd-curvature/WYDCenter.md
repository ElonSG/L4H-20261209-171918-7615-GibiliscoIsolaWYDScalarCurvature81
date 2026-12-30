# Local Schur monotonicity of Wigner–Yanase–Dyson scalar curvature

The Lean4Human target is `L4H-20261209-171918-7615-GibiliscoIsolaWYDScalarCurvature81`, frozen at baseline `429b1f747a0f712e6d554691513a7ba63849c76e`, target digest `6b603c9dbd6b298820d04b41941967162acd44ddeb038ea17fdb7afd3a8241e3`. The public detail showed `unproved`, no accepted solution and no proof or disproof receipt. The combined GitHub issue and PR index returned just PR 1, which admitted the target. The target uses the curvature of the trace-one manifold and the majorization order on decreasing spectra. This note proves the conclusion on a neighborhood of the uniform spectrum, with one relative radius for all dimensions and all WYD metrics. The global comparison in the target remains open. [Topic](https://lean4human.org/zh/problems/L4H-20261209-171918-7615-GibiliscoIsolaWYDScalarCurvature81) · [Frozen target](https://github.com/lean4human/L4H-20261209-171918-7615-GibiliscoIsolaWYDScalarCurvature81/blob/429b1f747a0f712e6d554691513a7ba63849c76e/lean/targets/proposition/Target.lean)

## Statement

Use Gibilisco and Isola's normalization. Write $a=1/p$, $k=a(1-a)$ and $w=2a-1$. For every $n\ge 2$ and admissible parameter $a\in[-1,2]$, the scalar curvature at eigenvalues $\lambda_i=(1+s_i)/n$, $\sum_i s_i=0$, satisfies
$$
\operatorname{Scal}_{p,n}(\lambda)
=(n^2-1)\left(\frac{n^2-4}{8}+\frac{n^2k}{2}\right)
- n w^2\frac{29n^2-36}{288}\sum_i s_i^2
+O_{a,n}(\lVert s\rVert_2^3).
$$
The endpoints $a=0,1$ denote the Bogoliubov–Kubo–Mori metric. At $a=1/2$ the curvature is constant by the Wigner–Yanase theorem. There exists one $\delta\in(0,1)$, independent of $n$ and $a$, such that if two spectra satisfy $\max_i|n\lambda_i-1|<\delta$, scalar curvature strictly increases with mixing for $a\ne1/2$, except for permutations of the same spectrum. For $n=1$ the spectrum is unique.

## Smooth kernel and the two axial quadratic coefficients

The reciprocal normalized function is
$$
 {1\over f(1+t)}=\frac{(1+t)^a-1}{a t}\,\frac{(1+t)^{1-a}-1}{(1-a)t}.
$$
Zero exponents have their logarithmic divided-difference value. Expanding the powers and multiplying the two series gives
$$
{1\over f(1+t)}=1-\frac{t}{2}+(\tfrac13-\tfrac{k}{12})t^2+(-\tfrac14+\tfrac{k}{8})t^3+(\tfrac15-\tfrac{13k}{90}+\tfrac{k^2}{360})t^4+O(t^5).
$$
Inverting yields the normalized function
$$
f(1+t)=1+\frac{t}{2}+\frac{k-1}{12}t^2+\frac{1-k}{24}t^3+\frac{3k^2+19k-19}{720}t^4+O(t^5).
$$
Write $q(u)=f'(u)/f(u)$ and $L(u)=-1+u q(u)$. If $q_j$ and $L_j$ are the coefficients at $u=1+t$, the ones needed here are
$$
 q_0=\tfrac12,\quad q_1=(2k-5)/12,\quad q_2=(3-2k)/8,\quad q_3=(2k^2+216k-251)/720,
\qquad L_0=-\tfrac12,\quad L_j=q_j+q_{j-1}\ (j\ge1).
$$
The Morozova–Chentsov kernel is $c(x,y)=[y f(x/y)]^{-1}$. It has degree $-1$ under common scaling. It is symmetric by the symmetry of $f$, and $c(x,x)=1/x$. In the notation of Gibilisco–Isola Equation (5.1), write $h=h_1-h_2/2+2h_3-h_4$. The only quadratic coefficients in its Taylor expansion at $(1,1,1)$ that contribute after summing over all triples of a centered spectrum are the three pure squares. By symmetry in the first two variables only two axial expansions are required. [Gibilisco–Isola, (5.1), Theorem 5.3, Definition 6.1](https://arxiv.org/pdf/math-ph/0407007v2#page=12) · [Dittmann, Corollary 1 and Theorem 1](https://arxiv.org/pdf/quant-ph/9906009v1#page=8)

For the first slice $h(u,1,1)$, the four components are
$$
h_1=\frac{L(u)-L(1)}{u-1},\qquad h_2=\left(\frac{1-f(u)}{u-1}\right)^2,\qquad
h_3=\frac{L(u)-L(1)}{u-1},\qquad h_4=L(u)L(1).
$$
For example, taking the derivative with respect to $y$ in the numerator of $h_1(u,y,1)$ at $y=1$ gives $c(u,1)(L(u)-L(1))$, and $\partial_1\log c(1,u)=L(u)$ by symmetry. The other formulas follow directly from $c(u,1)=1/f(u)$. This makes the coefficient of $t^2$ in $h(1+t,1,1)$ equal to
$$
 A=3L_3-\tfrac12(f_2^2+f_3)+\tfrac12 L_2=(7k^2+196k+49)/1440.
$$
Here $f_j$ denotes the Taylor coefficient of order $j$ in the displayed expansion of $f(1+t)$.

For the second slice $h(1,1,u)$, the components are
$$
 h_1=\frac{f(u)^2-u}{(u-1)^2},\qquad h_2=\left(\frac{c_1(1,u)}{c(1,u)}\right)^2=L(u)^2,
 \qquad h_3=u(q(u)+u q'(u)),\qquad h_4=u q(u)^2.
$$
Indeed, $c(1,1)=1$ and $c(1,u)=1/f(u)$ give $h_1$. The derivative limit in $h_2$ differentiates $c(\cdot,u)$ at 1. For $h_3$, differentiate $\partial_1\log c(u,x)=-q(u/x)/x$ in $x$ at 1. This gives $q(u)+u q'(u)$. The coefficient of $t^2$ in $h_3$ is $L_2+3q_3+4q_2+q_1$. Thus the second axial coefficient is
$$
\begin{split}
 B&=2 f_4+f_3+f_2^2-\tfrac12(L_1^2-L_2)
       +2(L_2+3q_3+4q_2+q_1)-(q_1^2+q_2+q_1)\\
  &=(-14k^2+188k-243)/1440.
\end{split}
$$
In particular $2A+B=29(4k-1)/288$. The first slice at $u=1$ gives $h(1,1,1)=3L_1-1/8-1/4=(4k-1)/8$. The off-diagonal derivatives in the frozen target have these same limits because the positive smooth kernel has removable divided differences. Its $h$ has degree $-1$ under common scaling, as each component does.

## Centered spectra and a uniform neighborhood

For centered $s$, terms with one coordinate linear vanish in the triple sum. Each mixed term is proportional to $(\sum_i s_i)^2=0$, and the pure-square contribution is $n^2(2A+B)\sum_i s_i^2$. By homogeneity the diagonal correction is $h(1+s_i,1+s_i,1+s_i)=h(1,1,1)/(1+s_i)$. It contributes $-h(1,1,1)\sum_i s_i^2$ at second order. The eigenvalues have an extra factor $1/n$, so multiply both contributions by $n$. The constant term then includes the trace-one constant $(n^2-1)(n^2-2)/4$ of Theorem 5.3. This gives the stated curvature expansion.

To make the neighborhood independent of the WYD parameter, regard $h_w$ as a function on the positive variables and on $-3\le w\le3$. The kernel factorizes as
$$
 c_w(x,y)=
 \left(\int_0^1 (y+v(x-y))^{(w-1)/2}\,dv\right)
 \left(\int_0^1 (y+v(x-y))^{(-w-1)/2}\,dv\right).
$$
The product is positive and smooth jointly in all variables, including at zero exponents. The appearance of $z$ in the divided differences of the curvature formula causes no singularity. For $h_1$ its numerator vanishes identically when either difference variable equals $z$, since $c_w(z,z)=1/z$ and $c_w$ is symmetric. Divide by the first and then the second difference using the integral of the corresponding partial derivative. For $h_2,h_3$ the same single-difference identity applies. All other denominators are positive. Thus $h_w$ is smooth, and it is even in $w$ because changing its sign exchanges the two kernel factors. Consequently
$$
 \widetilde h_w=\frac{h_w-h_0}{w^2}=\int_0^1(1-v)\,\partial_w^2 h_{vw}\,dv
$$
extends smoothly across $w=0$, where $h_0$ denotes the Wigner–Yanase kernel expression at $w=0$.

For centered $s$, define $F_{n,w}(s)$ by summing $\widetilde h_w(1+s_i,1+s_j,1+s_k)$ over triples and subtracting the diagonal sum. For $w\ne0$ its differences are the curvature differences divided by $nw^2$, since the curvature of Wigner–Yanase is constant. The quadratic computation gives, for every centered direction $v$,
$$
 D^2F_{n,w}(0)[v,v]=-\frac{29n^2-36}{144}\lVert v\rVert_2^2.
$$
The identity extends to $w=0$ by smoothness. Joint smoothness and compactness of the parameter interval give one $\delta\in(0,1)$ so that each entry of the spatial Hessian of $\widetilde h_w$ differs from its central value by less than $1/1000$ throughout $[1-\delta,1+\delta]^3$. A three-variable quadratic form with entries bounded by $1/1000$ in absolute value is bounded by $3/1000$ times the sum of the three squares. Applying this to each triple and to the diagonal correction bounds the change of the full Hessian by
$$
 \frac{9}{1000}(n^2+1)\lVert v\rVert_2^2.
$$
For $n\ge2$ this error is strictly less than $(29n^2-36)/144$. Thus $F_{n,w}$ is strictly concave on the convex centered relative neighborhood, uniformly in the sense that the same $\delta$ works for all dimensions and parameters. It is symmetric under permuting coordinates. If one spectrum is more mixed than another, it is a convex combination of permutations of the other spectrum. All these points remain in the neighborhood. Strict concavity gives the comparison, with equality only when the spectra differ by a permutation. [Constant Wigner–Yanase curvature, Gibilisco–Isola Theorem 7.2](https://arxiv.org/pdf/math-ph/0407007v2#page=14)

## Cross-checks and literature

- Andai Theorem 3.1, Equation (20), gives the exact qubit Taylor coefficient $\tfrac{100}{3}f^{(4)}(1)-140 f''(1)-120(f''(1))^2$. Substituting the displayed coefficients gives $(10/9)(4k-1)$. The formula above with $s=(r,-r)$, $n=2$, gives the same result and central value $6k$. In the logarithmic endpoint $k=0$ this gives $-10r^2/9$. At the constant-curvature point $k=1/4$ the coefficient is zero and the qubit value is $3/2$. Andai's examples of nonmonotone monotone metrics use general representing measures, with no identification with a WYD value in the inspected Theorems 3.2–3.3. [Andai, Equation (20)](https://arxiv.org/pdf/math-ph/0305060v1#page=11)
- The largest monotone metric is the WYD parameter $a=-1$, giving $k=-2$ and $w^2=9$. For the unscaled inputs $x_i=1+s_i$, Dittmann's separate formula preceding Equation (55) has three terms. Writing $U_z=\sum_x (x+z)^{-1}$, these are $-\tfrac52\sum_z zU_z^2$, $n\sum_z U_z$, and $(9/8-n^2)\sum_x x^{-1}$. If $Q=\sum_i s_i^2$, the respective quadratic contributions before multiplying by these three coefficients are $n^2Q/16$, $nQ/4$, and $Q$. Their combination gives $-(29n^2-36)Q/32$, the specialization of the formula above before the $n$ rescaling. [Dittmann, largest metric and Equation (55)](https://arxiv.org/pdf/quant-ph/9906009v1#page=14)
- Dittmann's Corollary 3 yields the central scalar curvature for any monotone metric from one kernel derivative. At the BKM endpoint his value is $(n^2-1)(n^2-4)/8$. His Theorem 3 reduces the global BKM conjecture to a separate concavity assertion. Andai's Theorems 4.3 and 4.4 give further conditional bounds there. Andai's later article on pull-back metrics considers an $\alpha$-geometry from a single embedding. Gibilisco–Isola's Proposition 6.2 identifies WYD with a dualized pull-back, so the later paper's qubit plots concern a different family. [Dittmann, p. 9](https://arxiv.org/pdf/quant-ph/9906009v1#page=9) · [Andai's BKM reduction](https://arxiv.org/pdf/math-ph/0310064v1) · [Pull-back paper](https://arxiv.org/pdf/math-ph/0604031v1)
- Lesniewski's 2026 Theorems 1.1 and 1.2 classify constant sectionally curved quantum monotone metrics. For $n\ge3$ the classification singles out Wigner–Yanase but Remark 5.4 explicitly leaves the scalar-curvature classification open there. This yields no comparison of scalar curvatures at two nearby spectra. Miller's 2024 v2 Section V states that global BKM monotonicity beyond qubits remains open and compares it with a Gaussian-state question. Targeted arXiv searches for WYD scalar curvature, scalar curvature of monotone metrics and Petz's conjecture found these closest articles. No consulted source gives the all-dimensional WYD Hessian and uniform relative neighborhood above. [Lesniewski, Theorems 1.1–1.2 and Remark 5.4](https://arxiv.org/pdf/2612.37330v1) · [Miller, Section V](https://arxiv.org/pdf/2404.09600v2#page=10)
- Gibilisco–Isola Theorem 8.2 claims that the conjectured monotonicity implies qubit concavity. In the qubit case majorization orders by $|r|$, so order monotonicity alone gives a maximum at $r=0$, and an additional argument is needed for concavity. For instance $g(r)=-r^2+r^4/2$ is even and strictly decreases with $|r|$ on $0<|r|<1$, while $g''(3/4)=11/8>0$. That example concerns the implication from the order condition, rather than the curvature of a WYD metric. The Hessian estimate above gives WYD concavity in the relative neighborhood. [Gibilisco–Isola, §8.1](https://arxiv.org/pdf/math-ph/0407007v2#page=15)

Lean checks the reciprocal and inverse Taylor coefficients as polynomial identities, logarithmic derivative coefficient relations, both axial simplifications and their normalized combination, cancellation of mixed quadratic monomials in the triple sum, and the numerical Hessian margin. The identification of these coefficients with derivatives of the frozen curvature, and the concavity and majorization argument, are given in the written proof. [Lean source](WYDCenter.lean)
