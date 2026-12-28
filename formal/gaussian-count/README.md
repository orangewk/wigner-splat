# Lean 4 proofs for "The number of Gaussians needed to approximate a jump"

This directory contains Lean 4 proofs of Theorem 1.1 and Corollary 1.2 of the paper "The number of Gaussians needed to approximate a jump" by Wataru Kawashima, version 2 (2026), [doi:10.5281/zenodo.25659019](https://doi.org/10.5281/zenodo.25659019), called "the paper" below. The theorems, lemmas and formulas have the same numbers in version 1.
The Lean files are the same as in the ZIP file of version v2 of the Zenodo record (2026-12-28).
The proofs use [Mathlib](https://github.com/leanprover-community/mathlib4).
`Wronskian.lean`, `Main.lean` and `Count.lean` were written by GPT-6.2-sol (OpenAI), the other files by Claude Opus 5.6 (Anthropic).

## Claims and theorems

| Claim in the paper | Lean theorem | File | Differences from the text |
|---|---|---|---|
| Theorem 1.1 | `error_lower_bound` | `Main.lean` | None. The positive lower bound for `\|a₊ - a₋\|` is the variable `a₀` |
| Corollary 1.2 (a) | `count_lower_bound_real` | `Count.lean` | The number `N_ε(f)` is not defined. The theorem says that every `k` for which a sum of `k` Gaussians has the relative error at most `ε` satisfies the bound, and `N_ε(f)` is the least such `k` |
| Corollary 1.2 (b) | `count_lower_bound` | `Count.lean` | The same for `N_ε(f)`. The dimension `d` is arbitrary, the paper has `d ≥ 2`. The set `B` is a Borel set. A Lebesgue measurable set `B` as in the paper contains a Borel set of the same measure, and the theorem applies to that set |

The paper has one constant `c` for (a) and (b). In Lean each part has its own constant, and the smaller one works for both.

Apart from these results and the steps of their proofs, nothing in the paper is formalized. This concerns in particular the extension of Theorem 1.1 to the norms of `L^p`, the examples for Corollary 1.2 (boxes, balls and other sets with a boundary of class `C¹`, the ground state with a hard wall), the upper bound (Proposition 1.3), the statements about fixed widths (Remark 1.4), about quantum states (Section 1.1) and about polynomials of higher degree (Remark 5.3), the numerical part (Section 7) and the statements in Section 9.
That `N_ε(f)` is finite, which the paper takes from the density of the sums of Gaussians in `L²`, is not formalized either. The bound does not depend on it.

The steps of the proof:

| Step in the paper | Lean theorem | File |
|---|---|---|
| Formula (2.4), and the degrees of the Wronskian determinants (Section 2.2) | `wr_mul_op_fn`, `op_fn_eq_zero`, `natDegree_wr_le`, `exists_entire` | `Wronskian.lean` |
| Formula (2.5): `ℒ x ^ s = Q / P` and the degrees of `P` and `Q` | `Win.P_mul_op_pow`, `Win.natDegree_P_le`, `Win.natDegree_Q_le`. The bounds for the degrees are `n²` and `n² + s`, weaker than in the paper | `Small.lean`, `Lists.lean` |
| Linear independence of the monomials and the exponentials (Section 2.2) | `linearIndependent_seq`, `wr_ne_zero` | `Codes.lean`, `Wronskian.lean` |
| Formula (2.6): the coefficients `r_i` | The definition `rr`, with logarithmic derivatives in place of the sums over the zeros. `Win.norm_rr_cI_sub_le`, `Win.norm_rr_cII_sub_le`: the bounds for `r_i - l_j` that follow from (2.6) | `Basic.lean`, `Lists.lean` |
| Regular radii, formulas (2.7) to (2.9) | `exists_regular`, `volume_regular_ge`, `Regular.dist_le`, `Regular.norm_eval_le` | `Radii.lean` |
| Lemma 3.1 (growth of slow functions) | `growth`, `Win.growth_slow` | `Growth.lean`, `Slow.lean` |
| Lemma 3.2 (zeros and logarithmic derivative) | `exists_zeros`, `Win.doubling`, `Win.exists_zeros_slow` | `ZerosScaled.lean`, `Slow.lean` |
| Lemma 4.1 (fast factors) | `iter_fast`, `Win.fastAt` | `Iterate.lean`, `Fast.lean` |
| Lemma 4.2 (elimination) | `elimination`, `Win.norm_op_le_integral` | `EliminationMain.lean`, `Small.lean` |
| Lemma 4.3 (lower bound for the operator on `x ^ s`) | `Win.op_pow_lower` | `Small.lean` |
| Lemma 5.1 (two constants) | `two_constants` | `TwoConstants.lean` |
| Proposition 5.2 (one interval of radii) | `window_bound` | `Window.lean` |
| Counting the intervals, end of the proof of Theorem 1.1 | `error_lower_bound` | `Main.lean` |

## Differences between the proofs

The plan of the proof is that of the paper. Mathlib v4.35.0 does not contain harmonic measure, logarithmic capacity, Harnack's inequality and the Bernstein–Walsh inequality. The first three of the following steps avoid them, the others are easier to formalize in this form:

- Lemma 5.1. The paper uses harmonic measure and capacity. The Lean proof interpolates the function at well-separated points of the set, which can be any set of measure at least `0.4ρ`, and uses the maximum principle. The bound has an additional constant factor, and the larger disc has the radius `8ρ` in place of `4ρ`.
- Lemma 3.2. The paper uses Harnack's inequality. The Lean proof divides by the zeros one after the other and uses the Borel–Carathéodory inequality twice.
- Lemma 3.1. The initial values on the short segment are estimated by interpolation at equidistant points in place of the Bernstein–Walsh inequality and Cauchy's estimates.
- Lemma 4.2. The test function is a power of `ρ² - (x - x₀)²` in place of a B-spline, and the transposed operators are estimated with Cauchy's inequality in a complex neighborhood of the interval.
- Exceptional radii are measured by Lebesgue measure on intervals `[a, 2a]` in place of the logarithmic measure.
- The numbers that are powers of `κ = k + s + 1` have larger exponents. For example, the relative distance from the zeros is `κ⁻¹³` in place of `1/(200 κ³)`, and the bound in Lemma 3.2 (a) is `exp (κ²⁷)` in place of `exp (C κ⁵)`. This affects only the constants `C` and `K` of Theorem 1.1, and with them `c` and `ε₀` of Corollary 1.2.

## Definitions that the statements rely on

Lean checks the proofs. Whether the statements say what the paper says has to be read off these definitions. All of them are in `Statement.lean`:

- `HasJump f x₀ s γ δ C₀ p aR aL`: formula (1.1) of the paper, with `aR` for `a₊` and `aL` for `a₋`. The conditions on the parameters are hypotheses of the theorems.
- `Rd d`: `ℝ^d` with the Euclidean norm, that is `EuclideanSpace ℝ (Fin d)`.
- `gaussian A b`: the function `x ↦ exp (½ xᵀ A x + bᵀ x)`. `IsGaussianMatrix A`: `A` is symmetric and `Re A` is negative definite.
- `Approx f ε k`: there is a sum `F` of `k` multiples of Gaussians on `ℝ^d` with `‖f - F‖ ≤ ε ‖f‖` in `L²`. `ApproxReal f ε k`: the same on `ℝ`, with the Gaussians `exp (a x² / 2 + b x)`, `Re a < 0`. The definitions have this meaning for `f` in `L²` and `ε > 0`, which the theorems assume. They use the norm `eLpNorm`, which can be `∞` for other `f`.

All other notions are those of Mathlib: `Polynomial`, `IntegrableOn`, `MemLp`, `eLpNorm`, `Submodule.orthogonal` and Lebesgue measure `volume`.

## Files

| File | Content |
|---|---|
| `Basic.lean`, `Wronskian.lean` | Terms, Wronskian determinants, the first-order factors and their product |
| `Codes.lean`, `Scales.lean`, `Lists.lean` | The two lists of terms, the sizes `λ_j(h)`, the exceptional points |
| `Radii.lean` | Regular radii, polynomials on circles |
| `Initial.lean`, `Paths.lean`, `Growth.lean` | Lemma 3.1 for a general system |
| `Zeros.lean`, `ZerosScaled.lean` | Lemma 3.2 for a general entire function |
| `Iterate.lean`, `TestFunction.lean`, `Elimination.lean`, `EliminationMain.lean` | Lemmas 4.1 and 4.2 for general coefficients |
| `Interpolation.lean`, `TwoConstants.lean` | Lemma 5.1 |
| `Slow.lean`, `Fast.lean`, `Small.lean` | The lemmas of Sections 3 and 4 for the two lists |
| `Propagate.lean`, `Decompose.lean`, `Window.lean` | Proposition 5.2 |
| `Statement.lean` | The definitions that the statements use |
| `Main.lean`, `Count.lean` | Theorem 1.1 and Corollary 1.2 |
| `Example.lean` | Functions that satisfy the hypotheses. Theorem 1.1 and Corollary 1.2 (a) for the characteristic function of `(0, 1)` |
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
lake env "$BIN/leanexport" GaussianCount.Count -- $(sed -n 's/#print axioms //p' GaussianCount/Check.lean) > count.ndjson
"$BIN/leanchecker" --from-export count.ndjson; echo "leanchecker: exit status $?"
"$BIN/leanchecker-paranoid" --from-export count.ndjson; echo "leanchecker-paranoid: exit status $?"
"$BIN/lean4lean" --import count.ndjson; echo "lean4lean: exit status $?"
"$BIN/con-leche" --verified count.ndjson; echo "con-leche: exit status $?"
"$BIN/con-ron" --verified count.ndjson; echo "con-ron: exit status $?"
"$BIN/nanoda_bin" nanoda.json; echo "nanoda: exit status $?"
```

with this `nanoda.json`:

```json
{"export_file_path": "count.ndjson", "use_stdin": false, "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
 "unpermitted_axiom_hard_error": true, "nat_extension": true, "string_extension": true}
```

## Record of checks

| Date | Check | Result |
|---|---|---|
| 2026-12-27 | `lake build`, Windows 11, all files | Completed without errors and warnings. No `sorry` in the sources |
| 2026-12-27 | Axioms of the 8 theorems listed in `Check.lean` | All 8 use only `propext`, `Classical.choice` and `Quot.sound`, the standard axioms of Lean |
| 2026-12-27 | The six checkers above on the export of the 8 theorems with everything they depend on (41,143 theorems and the definitions they use), Windows 11 | All six accept. The export contains no axioms other than `propext`, `Classical.choice` and `Quot.sound` |
| 2026-12-27 | The same six checkers on the export with the proof of `error_lower_bound` replaced by the proof of `window_bound` | All six reject it |
| 2026-12-27 | The hypotheses of the theorems can be satisfied: `interval_hasJump` for the characteristic function of `(0, 1)`, `cylinder_hasJump` for the characteristic function of a cylinder in `ℝ^d` with an arbitrary axis (`Example.lean`) | Proved. These theorems are not part of the export |
| 2026-12-27 | Comparison of the Lean statements with Theorem 1.1 and Corollary 1.2 of the paper by two language models, GPT-6.2-sol (OpenAI) and Gemini 4 Neon (Google), which received the statements and the definitions but not the proofs | Both answer that each Lean statement implies the statement in the paper. The steps that they name are the ones in the table of claims above, the common constant `c`, and a smaller `ε₀ ≤ 1/e`, for which the logarithms are positive. No human expert has made this comparison |

## License

The code is released under the MIT License, see [`LICENSE`](../../LICENSE).
