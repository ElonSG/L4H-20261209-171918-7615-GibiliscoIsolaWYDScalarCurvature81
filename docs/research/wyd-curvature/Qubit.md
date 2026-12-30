# Global scalar-curvature monotonicity for a single qubit

For every admissible Wigner–Yanase–Dyson parameter, scalar curvature is Schur-increasing on the faithful qubit states. It increases strictly under a strict mixing comparison except at the Wigner–Yanase parameter, where it is constant. This proves the dimension-two restriction of Gibilisco–Isola Conjecture 8.1. The conjecture also quantifies over all higher dimensions. [Fixed source, §8](https://arxiv.org/pdf/math-ph/0407007v2#page=14) · [Lean4Human 7615](https://lean4human.org/zh/problems/L4H-20261209-171918-7615-GibiliscoIsolaWYDScalarCurvature81)

Use the authors' normalization and set $a=1/p$, $b=1-a$. The parameter range is $-1\le a\le2$, using the logarithmic limit at $a=0,1$. With decreasing eigenvalues $(1+r)/2,(1-r)/2$, one has $0\le r<1$, and the more mixed spectrum has the smaller $r$. This is the direction in the frozen proposition, where for dimension two the only nonzero proper partial sum is the first eigenvalue. The logarithmic endpoints are the BKM metric. Andai's introduction credits Petz's 1994 paper for verifying the BKM qubit comparison, and Miller's Section V likewise records the two-dimensional case as known. The proof below recovers that endpoint as part of the same argument for the WYD family. The constant Wigner–Yanase case $a=1/2$ is Gibilisco–Isola Theorem 7.2. [Andai, p. 2](https://arxiv.org/pdf/math-ph/0310064v1#page=2) · [Petz, 1994](https://doi.org/10.1063/1.530611) · [Miller, Section V](https://arxiv.org/pdf/2404.09600v2#page=10)

For the normalized function $f(t)=ab(t-1)^2/((t^a-1)(t^b-1))$, write $\theta=\arcsin r$ and $r=\tanh u$. The metric is $d\theta^2+\Phi(\theta)^2d\Omega^2$, where $d\Omega^2$ is the unit sphere metric and
$$
 \Phi^2=\frac{r^2}{(1+r)f((1-r)/(1+r))}
       =\frac{\sinh(au)\sinh(bu)}{ab\cosh u}.
$$
Here $(1-r)/(1+r)=e^{-2u}$, and at $b=0$ the quotient $\sinh(bu)/b$ is $u$. Put $K_r=-\Phi''/\Phi$ and $K_t=(1-\Phi'^2)/\Phi^2$, with derivatives in $\theta$. The scalar curvature is $4K_r+2K_t$. Smoothness and the Fisher normalization give $\Phi(0)=0$ and $\Phi'(0)=1$. [Lesniewski, Eqs. (2.2)–(2.4)](https://arxiv.org/pdf/2612.37330v1#page=4)

By symmetry take $a>b$, so $a>|b|$. For $u>0$ define
$$
 X=a\coth(au),\quad Y=b\coth(bu),\quad T=\tanh u,\quad c=a-b,\quad G=(X-Y)/c.
$$
At $b=0$ let $Y=1/u$. Since $X+Y>|a|+|b|\ge1$, the derivative $P=d\log\Phi/du=(X+Y-T)/2$ is positive. Using $d/d\theta=\cosh u\,d/du$, $X'=a^2-X^2$ and $Y'=b^2-Y^2$ gives
$$
 4\Phi''/\Phi=4\cosh^2 u(P'+P^2+TP)=-1+c^2\cosh^2 u(1-G^2),\qquad G'=1-G(X+Y).
$$
The primes on $P,X,Y,G$ in this calculation denote differentiation in $u$.

The function $J(z)=z\coth z$ extends to $J(0)=1$. On $z>0$, its derivative lies in $(0,1)$. Indeed $J'(z)=(\sinh z\cosh z-z)/\sinh^2 z>0$, and $J'(z)<1$ follows from $\sinh z\,e^{-z}=(1-e^{-2z})/2<z$. The mean value theorem applies also when $|b|u=0$ and gives $0<X-Y<a-|b|\le c$. Thus $0<G<1$. If $c\ge1$, the positive terms $X,Y$ give $X+Y>G$. If $c<1$, then $a,b>0$, and
$$
 c(X+Y)-(X-Y)=2ab(\coth(bu)-\coth(au))>0.
$$
Therefore $G'<1-G^2$. At zero, $J(z)=1+z^2/3+O(z^4)$, so $G(0)=0$. The mean value theorem for $\operatorname{artanh}G$ gives $G(u)<T$. Now
$$
 \frac{d}{du}\bigl[\cosh^2 u(1-G^2)\bigr]
 =2\cosh^2 u\bigl[T(1-G^2)-GG'\bigr]>0.
$$
So $K_r$ decreases strictly over the positive radii.

Since $\Phi'>0$, the identity
$$
 K_t(\theta)=\frac{\int_0^\theta 2\Phi(v)\Phi'(v)K_r(v)\,dv}{\Phi(\theta)^2}
$$
shows $K_t(\theta)>K_r(\theta)$ for $\theta>0$. It follows by integrating $-2\Phi'\Phi''$, with the denominator also equal to the integral of the weights. Differentiating gives $K_t'=2(\Phi'/\Phi)(K_r-K_t)<0$. Thus the scalar curvature strictly decreases with $r$ on $(0,1)$. Smoothness extends the strict comparison to the center, which is the only repeated-eigenvalue case for a qubit. The pure boundary $r=1$ falls outside the positive-definite target.

As an exact check away from the center, take $a=2$, $b=-1$ and $u=\log 2$, giving $r=3/5$ and spectrum $(4/5,1/5)$. Then $\Phi^2=9/16$, $\Phi'=25/16$, $K_r=-25/8$ and $K_t=-41/16$, so the scalar curvature is $-141/8$. In Dittmann's formula for the largest monotone metric, $U_z=\sum_x(x+z)^{-1}$ takes the values $13/8$ and $7/2$. The expression $-\tfrac52\sum_z zU_z^2+2\sum_z U_z+(9/8-4)\sum_x x^{-1}+3/2$ also gives $-141/8$. [Dittmann, largest monotone metric](https://arxiv.org/pdf/quant-ph/9906009v1#page=14)

`WYDQubit.lean` checks the radial algebra and the scaled hyperbolic cotangent estimates. `WYDComparison.lean` verifies the strictly decreasing tangential curvature using Cauchy's mean value theorem in place of the integral. `WYDTargetAudit.lean` checks the frozen qubit mixing order, radius range and kernel diagonal. The normalized warp formula and its application to the frozen spectral sum use the written proof and the cited geometric curvature formulas. The entire frozen conjecture remains open here.

This technical contribution was developed with Codex (GPT-6) and the Lean4Human Auto skill, version 2.22.0. The research worker derived the hyperbolic comparison and audited its references. The coordinating worker independently checked the proof and implemented the Cauchy mean value comparison in Lean.
