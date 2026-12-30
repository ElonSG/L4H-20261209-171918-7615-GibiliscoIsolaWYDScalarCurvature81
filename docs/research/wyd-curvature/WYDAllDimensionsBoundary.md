# A uniform near-pure mixing sector in every dimension

There are constants $\delta>0$ and $\tau>0$ which are independent of $n\ge2$ and of $1\le p\le\infty$ with the following property. Put $m=n-1$, and let positive trace-one eigenvalues satisfy
$$
 \lambda_1\le\cdots\le\lambda_m < \lambda_n,\qquad
 \frac{\lambda_m}{\lambda_1}\le1+\delta,\qquad
 \frac{\lambda_1}{\lambda_n}<\tau.
$$
At every unequal pair the infinitesimal mixing derivative of the WYD scalar curvature is strictly positive if $p\ne2$. At $p=2$ the curvature is constant. For each fixed $n$ such spectra approach a pure state through the strictly positive simplex. The asserted signs are pointwise directional signs, with the given sector as their domain. [Three-level two-scale estimates](WYDBoundary.md) · [Uniform central Hessian](WYDCenter.md)

## The small spectral block

Write $w=2/p-1$, interpreting the two endpoints as BKM. Set $d_w=h_w(1,1,1)=-w^2/8$, and let $F_m$ denote the homogeneous curvature sum without the trace-one constant. In terms of the fully symmetric kernel $H_w$, define
$$
 \widehat H_w=\frac{H_w-H_0}{w^2},\qquad
 \widehat F_m=\frac{F_m}{w^2}.
$$
At $w=0$ both expressions have the smooth Taylor extension. Indeed $H_w$ is even in $w$. The Wigner–Yanase $F_m$ is identically zero on trace-one spectra, by the constant-curvature theorem and the exact trace-one addition to $F_m$. By homogeneity it is zero throughout the positive orthant. Therefore
$$
 \widehat F_m(u)=\sum_{i,j,k=1}^m\widehat H_w(u_i,u_j,u_k)
                      +\frac18\sum_{i=1}^m \frac1{u_i}.
$$
This holds also at the logarithmic endpoints. The fixed-coordinate mixing signs of $F_m$ are the signs of $\widehat F_m$ for $w\ne0$. [Gibilisco–Isola, Theorem 7.2](https://arxiv.org/pdf/math-ph/0407007v2#page=14)

At $u=(1,\ldots,1)$ the value of $\widehat F_m$ is $-(m^3-m)/8$ and its degree is $-1$. Euler's identity and symmetry give
$$
  \partial_{u_i}\widehat F_m(1,\ldots,1)=(m^2-1)/8\qquad(1\le i\le m).
$$
Choose a small cube $[1,1+\delta]^m$. The compact parameter interval and joint smoothness of $\widehat H_w$ give one $\delta>0$ such that each first partial of $\widehat H_w$ differs from its value at $(1,1,1)$ by at most $1/1000$ on the three-dimensional cube. The same holds for the derivative of the diagonal correction in its one-dimensional interval if $\delta$ is decreased. The sum for a first partial contains three sums of $m^2$ terms and one diagonal term. Thus its deviation is at most $(3m^2+1)/1000$. For $m\ge2$ its central value is at least $3m^2/32$. On the entire cube we therefore have
$$
 \partial_{u_i}\widehat F_m(u)\ge m^2/16.
$$

The centered Hessian at the uniform block has the exact value
$$
 D^2\widehat F_m(1,\ldots,1)[v,v]
   =-\frac{29m^2-36}{144}\lVert v\rVert_2^2
       \quad\text{when }\sum_i v_i=0.
$$
By choosing the same $\delta$ smaller, the Hessian perturbation is at most $9(m^2+1)\lVert v\rVert_2^2/1000$ by the three-variable bound. Since $m\ge2$, the central coefficient has magnitude at least $(5/36)m^2$. In the cube one obtains the simpler bound
$$
 D^2\widehat F_m(u)[v,v]\le -(m^2/10)\lVert v\rVert_2^2
        \qquad\left(\sum_i v_i=0\right).
$$
For $u_i<u_j$, apply this to $v=e_i-e_j$ on the segment from $u$ to the spectrum with its $i,j$ coordinates averaged. The directional derivative vanishes at the averaged point by symmetry. Integrating the Hessian bound along the segment of length parameter $(u_j-u_i)/2$ gives
$$
 (\partial_{u_i}-\partial_{u_j})\widehat F_m(u)
    \ge (m^2/10)(u_j-u_i).
$$
The numerical margins are independent of $m$ and $p$.

## Adding a single large eigenvalue

Write the unnormalized inputs as $(tu_1,\ldots,tu_m,z)$, with $u_i\in[1,1+\delta]$ and $z$ in a compact positive interval containing 1. Fix $t>0$ in the derivative calculations and put $R=1/t$. Symmetric triple counting and homogeneity give
$$
 \widehat F_n(tu,z)=t^{-1}(\widehat F_m(u)+\widehat E_t(u,z)),
 \quad
 \widehat E_t(u,z)=3\sum_{i,j=1}^m\widehat H_w(u_i,u_j,Rz)
                         +3\sum_{i=1}^m\widehat H_w(u_i,Rz,Rz).
$$
The diagonal triple at the single large index cancels with its diagonal correction. Equal values at different indices remain with their multiplicities. The first mixed term has two small slots. The second mixed term has one. The coefficient three accounts for the positions of the large or small slot. In both kernels, derivatives are in the compact unscaled variables $u_i,u_j,z$, with the repeated large argument in the second pattern differentiated as part of the composition.

The estimates and even-parameter Taylor division in the near-pure qutrit proof show that each mixed kernel above, as a function of its compact coordinates, has $C^2$ norm at most $\epsilon_t\to0$, uniformly in $w$. Reusing the same per-kernel bound yields
$$
 |\partial_i\widehat E_t|\le(6m+3)\epsilon_t,\qquad
 |\partial_z\widehat E_t|\le3(m^2+m)\epsilon_t.
$$
For a direction $v=e_i-e_j$ with $i\ne j$, only pairs of small indices with at least one index in $\{i,j\}$ contribute a second derivative to the first sum. There are at most $4m$ such pairs, including repetitions. Each second derivative along $v$ of one term is at most $4\epsilon_t$ in absolute value, by bounding the four Hessian entries. In the second sum only its two terms at $i,j$ contribute, each bounded by $\epsilon_t$. This gives
$$
 |D^2\widehat E_t[v,v]|\le(48m+6)\epsilon_t.
$$
By symmetry the directional derivative of $\widehat E_t$ vanishes at the equalized point. Integration along the same mixing segment gives
$$
 |(\partial_i-\partial_j)\widehat E_t|\le(24m+3)\epsilon_t(u_j-u_i).
$$
The normalized errors can be absorbed with one threshold $t_0$ for every $m\ge2$, for instance once $t<1$ and $\epsilon_t<1/1000$. A small-to-small mixing derivative of $\widehat F_n$ has factor $t^{-2}$ times the sum of the small-block derivative and its error. A large-to-small mixing derivative has factor $t^{-2}$ times
$$
 \partial_i \widehat F_m+\partial_i\widehat E_t-t\partial_z\widehat E_t.
$$
For $m\ge2$, $(6m+3)+3(m^2+m)=3m^2+9m+3<9m^2$, so the latter expression also retains its strict sign. For $m=1$ use the global qubit result. By symmetry these exhaust the unequal pairs. To realize the stated trace-one sector, divide by $\lambda_n$ and take $z=1$, $t=\lambda_1/\lambda_n$, and $u_i=\lambda_i/\lambda_1$. A common positive rescaling preserves the signs by homogeneity. This completes the uniform sector proof.

The Lean module verifies the triple count when one eigenvalue is appended, the mixed-limit cancellation, both sets of uniform numerical margins, and the mean value estimate used at equal small eigenvalues. The compact differentiability estimates linking the kernel to the curvature are given in the written argument. [Lean source](WYDSector.lean)
