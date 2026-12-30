# Wigner–Yanase–Dyson scalar curvature under mixing

For faithful qubits, the scalar curvature of every Wigner–Yanase–Dyson (WYD) metric increases strictly with mixing of distinct spectra, except for the Wigner–Yanase metric, whose curvature is constant. The argument independently recovers the known qubit result at the logarithmic Bogoliubov–Kubo–Mori endpoint. In arbitrary dimension the same comparison holds in one relative neighborhood of the uniform spectrum, with radius independent of the dimension and metric. The comparison for unrestricted spectra in dimension three and higher remains open. These results concern part of [Gibilisco–Isola Conjecture 8.1](https://arxiv.org/pdf/math-ph/0407007v2#page=14) at the [frozen topic target](../../../lean/targets/proposition/Target.lean).

- [Qubit argument](Qubit.md) derives the strict comparison from the warped metric. The Lean companion verifies the algebraic radial identity, the scaled hyperbolic cotangent bounds, and the passage from radial to tangential curvature by Cauchy's mean value theorem. [Radial Lean lemmas](WYDQubit.lean) · [Tangential Lean lemmas](WYDComparison.lean)
- [Uniform-neighborhood argument](WYDCenter.md) computes the spectral Hessian and obtains a common radius by smoothness and compactness. The Lean companion verifies the coefficient identities, the triple-sum cancellation, and the Hessian error margin. [Hessian Lean lemmas](WYDCenter.lean)
- The target audit imports the exact frozen proposition. It checks the qubit mixing order, the radius range, and the WYD kernel diagonal for $p>1$. The identification of the geometric quantities with the frozen curvature and the resulting monotonicity statements are given by the written arguments. [Target audit](WYDTargetAudit.lean)
- The exact two-coordinate criterion retains the diagonal subtraction and the multiplicities of repeated eigenvalues. A rational Jensen witness at $p=3$ rules out a sufficient condition based on distributing the diagonal subtraction separately across triples. [Two-coordinate criterion](SchurKernel.md) · [Lean certificate](WYDKernelBarrier.lean)
- Near a pure state, there is a sector where every unequal pair has a strictly positive mixing derivative. Its defining ratios are uniform in dimension and in the parameter range $1\le p\le\infty$, with constant curvature at $p=2$. For qutrits at a fixed parameter, the sign also holds near the rank-two face when the two larger eigenvalues have bounded ratio. The boundary analysis excludes corrected-kernel concavity throughout the same parameter range outside $p=2$. [Two-scale analysis](WYDBoundary.md) · [Uniform sector](WYDAllDimensionsBoundary.md) · [Rank-two boundary](WYDRankTwo.md) · [Lean kernel identities](WYDBoundaryModel.lean) · [Lean spectral sums and margins](WYDSector.lean)

- The one-small-eigenvalue result gives a threshold uniform in $1\le p\le\infty$ at fixed dimension and fixed ratio bound on the other eigenvalues. Its limiting spectra have rank $n-1$. Separate estimates at BKM and Wigner–Yanase supply the uniformity. A qubit derivative estimate extends the near-pure qutrit sector to any prescribed finite ratio bound on the two small eigenvalues, also uniformly in parameter. [Fixed-parameter proof](WYDSingleSmall.md) · [Parameter-uniform proof](WYDSingleSmallUniform.md) · [Both qubit partial derivatives](WYDQubitPartials.md)

- At the dual parameters $p=3$ and $p=3/2$, proportional equalization strictly increases curvature at every positive spectrum with two distinct values and arbitrary multiplicities. The companion checks the multiplicities, rational curvature profile and sign of its derivative. [Two-value proof](WYDTwoValues.md) · [Lean lemmas](WYDTwoValues.lean)
- The same two-value comparison holds on open intervals about those two parameters, uniformly in the dimension, multiplicities and positive ratio. [Parameter neighborhoods](WYDTwoValueNeighborhood.md) · [Lean derivative identities](WYDTwoValueNeighborhood.lean)
- At BKM and on a single interval immediately above $p=1$, the two-value comparison holds for all multiplicities and ratios. Four exponential series control the derivative margins at the endpoint. The Lean companion checks the sign of every coefficient. [Logarithmic comparison and uniform extension](WYDLogarithmicTwoValue.md) · [Lean coefficient proof](WYDLogarithmicTwoValue.lean) · [Symbolic coefficient calculation](logarithmic-numerators.rs)

## Reproduce the Lean checks

From this directory, run

~~~sh
sh replay.sh /path/to/prepared/topic/lean/environment
~~~

The supplied directory must contain the dependencies of the topic's pinned Lean 4.35.0 environment. The script compares its three lock files against the original topic environment, verifies the frozen target digest, elaborates the target and fourteen Lean modules in an empty directory and invokes the Lean kernel checker. Warnings are treated as errors.

The Codex GPT-6 literature agent developed the curvature proofs, checked the literature and the frozen statement, and formalized the Hessian, radial and target-audit lemmas. The Codex GPT-6 coordinator independently checked the written arguments, formalized the tangential comparison and assembled the source replay. The original additions are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
