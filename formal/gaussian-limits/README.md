# Limits of sums of k Gaussians: Lean 4 formalization

Lean 4 proofs of Theorems 1.1 and 1.2 and of Corollary 1.3 of the paper [Limits of sums of k Gaussians with variable widths](https://doi.org/10.5281/zenodo.25620150) (called "the paper" below).
The Lean files are the same as in the ZIP file of version v1 of the Zenodo record (2026-12-25).
The proofs use [Mathlib](https://github.com/leanprover-community/mathlib4).
`Degree.lean` was written by GPT-6.2-sol (OpenAI), the other files by Claude Opus 5.6 (Anthropic).

## Claims and theorems

| Claim in the paper | Lean theorem | File | Differences from the text |
|---|---|---|---|
| Theorem 1.1 | `limit_of_exponential_sums` | `Main.lean` | `d`, `k` and `m` may be 0. The difference `m - 1` in (d) is that of natural numbers, so it is 0 for `m = 0` |
| Theorem 1.2 | `limit_of_gaussian_sums` | `MainGaussian.lean` | The set of Gaussians from which the terms are taken does not occur, because the conclusion does not depend on it. `d` and `k` may be 0. The degree bound is written as `2 (deg P + 1) ≤ μ (μ + 1)` |
| Corollary 1.3 (a), (b) | `closure_of_gaussian_sums` | `MainClosure.lean` | `d` may be 0. The closure in `H^σ` is a set of tempered distributions, so the theorem compares it with the image of the closure in `L²` |
| Corollary 1.3 (c) | `mem_closure_gaussian_sums_iff` | `Products.lean` | `d` may be 0. The finite sum may be empty |

Theorem 1.5, Proposition 5.1, the remarks and the examples of the paper are not formalized.
The project [`gaussian-closure`](../gaussian-closure/README.md) covers Theorem 1.4, with a different proof, and the statement about `K_ε(f)` in Section 4.

The lemmas are formalized as far as these results need them:

| Claim in the paper | Lean theorem | File |
|---|---|---|
| Lemma 2.1 (annihilation) | `steps_blocks`, `exists_elimination` | `Annihilation.lean`, `Elimination.lean` |
| Lemma 2.3, second part (degree) | `totalDegree_le_of_tendsto` | `Degree.lean` |
| Lemma 2.4 (independence) | `eq_zero_of_expSum_eq_zero` | `Independence.lean` |
| Proof of Theorem 1.2: the exponents in the limit are those of Gaussians | `isGaussianMatrix_of_memLp` | `Nondegenerate.lean` |

## Differences between the proofs

- The paper uses compactness in spaces of entire functions (Lemma 2.2 and Montel's theorem) and the growth estimate of Lemma 3.1. The Lean proof uses the estimate `exists_taylor` (`Taylor.lean`) instead.
  It says that a sum of exponentials of polynomials with small coefficients and without constant term is close to a polynomial `T P` on all of `ℂ^d`, with an error that is proportional to the largest coefficient of `T P`.
  After that only compactness in finite-dimensional spaces is used.
- For Corollary 1.3 (c) the paper uses products of difference quotients. The Lean proof multiplies by one variable at a time (`tendsto_polyGaussian`).
- The multiplicities of the operators in `steps_blocks` are larger than in Lemma 2.1.

## Definitions that the statements rely on

Lean checks the proofs. Whether the statements say what the paper says has to be read off these definitions:

- `toC x` (`Basic.lean`): the point `x` of `ℝ^d` as a point of `ℂ^d`. The space `ℝ^d` is `Fin d → ℝ` with Lebesgue measure `volume`. Its norm in Mathlib is the maximum norm; the notions that occur in the theorems do not depend on the choice of the norm.
- `coeffNorm p` (`Basic.lean`): the largest absolute value of a coefficient of `p`.
- `gaussian A b` (`Quadratic.lean`): the function `x ↦ exp (½ xᵀ A x + bᵀ x)`.
- `IsGaussianMatrix A` (`Quadratic.lean`): `A` is symmetric and `Re A` is negative definite.
- `Rd d`, `L2 d` (`Sobolev.lean`): `ℝ^d` with the Euclidean norm, that is `EuclideanSpace ℝ (Fin d)`, and the Hilbert space `L²(ℝ^d)` of complex functions. Corollary 1.3 is stated for these spaces.
- `gaussians d`, `gaussianSums 𝒜 k` (`Closure.lean`): the set of all Gaussians on `ℝ^d`, and the set `G_k(𝒜)` as a subset of `L²(ℝ^d)`.
- `sobolevClosure σ G` (`Sobolev.lean`): the closure of `G` in `H^σ(ℝ^d)`. Mathlib defines membership in `H^σ(ℝ^d)` (`MemSobolev`), but not the norm. The norm used here is the `L²` norm of the Bessel potential. Mathlib's Fourier transform has the kernel `exp (-2πi x·ξ)`, so this norm is equivalent to the one defined with the kernel `exp (-i x·ξ)`, but not equal to it.

All other notions are those of Mathlib: `MvPolynomial`, `LocallyIntegrableOn`, `MemLp`, `TendstoLocallyUniformly`, `iteratedFDeriv`, and the Schwartz space `𝓢(Fin d → ℝ, ℂ)`.
Convergence in the sense of distributions and weak convergence in `L²` are written out as the convergence of the integrals against all test functions.

## Files

| File | Content |
|---|---|
| `Basic.lean`, `Calculus.lean` | Sums of exponentials of polynomials, coefficients, derivatives |
| `Annihilation.lean`, `Independence.lean` | Products of first-order operators annihilate the sums; exponentials of distinct polynomials are independent |
| `Perturbation.lean`, `Line.lean`, `Taylor.lean`, `ExpApprox.lean` | Sums with small exponents are close to polynomials |
| `Extraction.lean`, `NullSet.lean`, `Entire.lean`, `Translation.lean` | Subsequences; zeros of polynomials; derivatives of entire functions and Schwartz functions; translates of square integrable functions |
| `Elimination.lean`, `Determination.lean`, `Limit.lean` | The terms with divergent exponents do not contribute to the limit; the main step |
| `Degree.lean` | The bound for the degrees |
| `Main.lean` | Theorem 1.1 |
| `Quadratic.lean`, `Nondegenerate.lean`, `MainGaussian.lean` | Theorem 1.2 |
| `Sobolev.lean`, `Closure.lean`, `MainClosure.lean` | Closures in Sobolev spaces; Theorem 1.2 for sequences in the Hilbert space `L²(ℝ^d)`; Corollary 1.3 (a), (b) |
| `Products.lean` | Corollary 1.3 (c) |
| `Example.lean` | A sequence that satisfies the hypotheses of the theorem on Gaussians |
| `Check.lean` | Prints the axioms that the theorems use |

## Build

1. Install [elan](https://github.com/leanprover/elan), the Lean version manager.
2. In this directory, run `lake exe cache get` to download the compiled Mathlib (several GB).
3. Run `lake build`.

The versions are pinned: Lean 4.35.0 (`lean-toolchain`) and Mathlib v4.35.0 (`lake-manifest.json`).

## Check the proofs with other checkers

The Lean 4.35.0 toolchain contains six programs that check exported proofs. `leanchecker` and `leanchecker-paranoid` use Lean's own kernel; `lean4lean`, `nanoda`, `con-leche` and `con-ron` are separate implementations.
On Linux with bubblewrap, `lake check --paranoid` builds the project, exports it and runs all six. That command has not been run for this project.
On other systems, build the project, export the theorems listed in `Check.lean` with everything they depend on, and run the checkers on the export (bash). Each checker exits with status 0 if it accepts the export:

```
BIN="$(lean --print-prefix)/bin"
lake env "$BIN/leanexport" GaussianLimits.MainClosure GaussianLimits.Products -- $(sed -n 's/#print axioms //p' GaussianLimits/Check.lean) > limits.ndjson
"$BIN/leanchecker" --from-export limits.ndjson; echo "leanchecker: exit status $?"
"$BIN/leanchecker-paranoid" --from-export limits.ndjson; echo "leanchecker-paranoid: exit status $?"
"$BIN/lean4lean" --import limits.ndjson; echo "lean4lean: exit status $?"
"$BIN/con-leche" --verified limits.ndjson; echo "con-leche: exit status $?"
"$BIN/con-ron" --verified limits.ndjson; echo "con-ron: exit status $?"
"$BIN/nanoda_bin" nanoda.json; echo "nanoda: exit status $?"
```

with this `nanoda.json`:

```json
{"export_file_path": "limits.ndjson", "use_stdin": false, "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
 "unpermitted_axiom_hard_error": true, "nat_extension": true, "string_extension": true}
```

## Record of checks

| Date | Check | Result |
|---|---|---|
| 2026-12-25 | `lake build`, Windows 11, all files | Completed without errors and warnings. No `sorry` in the sources |
| 2026-12-25 | Axioms of the 9 theorems listed in `Check.lean` | All 9 use only `propext`, `Classical.choice` and `Quot.sound`, the standard axioms of Lean |
| 2026-12-25 | The six checkers above on the export of the 9 theorems with everything they depend on (46,514 theorems and the definitions they use), Windows 11 | All six accept. The export contains no axioms other than `propext`, `Classical.choice` and `Quot.sound` |
| 2026-12-25 | The same six checkers on the export with the proof of `closure_of_gaussian_sums` replaced by the proof of `gaussianSums_nonempty` | All six reject it |
| 2026-12-25 | The hypotheses of `limit_of_gaussian_sums` can be satisfied: `exists_gaussian_sums_with_limit` (`Example.lean`), for a constant sequence with one Gaussian | Proved. This theorem is not part of the export |
| 2026-12-25 | Comparison of the Lean statements with Theorems 1.1 and 1.2 and Corollary 1.3 of the paper by two language models, GPT-6.2-sol (OpenAI) and Gemini 4 Neon (Google), which received the statements and the definitions but not the proofs | Both answer that each Lean statement implies the statement in the paper. No human expert has made this comparison |
