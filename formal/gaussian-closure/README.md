# Gaussian closure: Lean 4 formalization

Lean 4 proofs of Lemma 1, Theorems 1 and 2, and Corollary 3 of the
[direct proof of the closure theorem](../../docs/2026-12-25-gaussian-closure-direct-proof--wip.md) (in Japanese; called "the document" below).
The proofs use [Mathlib](https://github.com/leanprover-community/mathlib4). They were written by Claude Opus 5.6.
Corollary 3 is Theorem 1.4 of the paper [Limits of sums of k Gaussians with variable widths](https://doi.org/10.5281/zenodo.25620150).

## Claims and theorems

| Claim in the document | Lean theorem | File | Differences from the text |
|---|---|---|---|
| Lemma 1 | `stepL_blocks`, with `lam_prod_adj` for the link to integrals against test functions | `Basic.lean` | The list of factors is ordered as in the text, but each multiplicity is at least the one in the text (it is computed with `m` where the text has `m − 1`). The smaller multiplicities of the text are not formalized |
| Theorem 1 | `ae_eq_zero_of_tendsto_expSum` | `Main.lean` | Slightly more general: `J` is any nonempty open subset of `I`, and `k` and `m` may be 0 |
| Theorem 2 | `exists_analyticOnNhd_of_tendsto_expSum` | `Analytic.lean` | `k` and `m` may be 0 |
| Theorem 1 for a set `Z` of positive measure instead of an interval | `ae_eq_zero_of_tendsto_expSum_of_measure_ne_zero` | `Analytic.lean` | In the text this step is part of the proof of Corollary 3 |
| Corollary 3, `d = 1` | `notMem_closure_gaussianSums`, `tendsto_approxCost_gaussians`, `approxCost_gaussians_lt_top` | `Gaussian.lean`, `Density.lean` | The text measures the error relative to the norm of the target, `approxCost` measures the distance itself. For a fixed nonzero target this only rescales `ε` |
| Corollary 3, `d = 1`, number defined by the fidelity | `tendsto_fidelityCost_gaussians`, `fidelityCost_gaussians_lt_top`; for states supported in a half-line `tendsto_fidelityCost_gaussians_of_halfLine` | `Gaussian.lean`, `Density.lean` | Finiteness is proved for every `ε > 0`, the text takes `0 < ε < 1`. The half-line is `x < 0`, where the state vanishes |
| Corollary 3, any `d` | `notMem_closure_gaussianSumsD`, `tendsto_approxCost_gaussiansD`, `approxCost_gaussiansD_lt_top` | `Multi.lean`, `Density.lean` | The proof differs: the text argues one coordinate at a time, and the Lean proof shows that the zero set of the limit is invariant under translations up to null sets (`ae_zero_or_ae_ne_zero`). The error is measured as for `d = 1`. `d` may be 0 |
| Corollary 3, any `d`, number defined by the fidelity | `tendsto_fidelityCost_gaussiansD`, `fidelityCost_gaussiansD_lt_top` | `Multi.lean`, `Density.lean` | Finiteness is proved for every `ε > 0`, the text takes `0 < ε < 1`. `d` may be 0 |

The project [`gaussian-limits`](../gaussian-limits/README.md) covers Theorem 4 (Theorem 1.2 (a) of the paper), the consequence (a) (Corollary 1.3 (c)), and the description of the limits for `m = 1` in the first half of (d) (the case `m = 1` of Theorem 1.1).
Lemma 5, the consequences (b), (c2), (c3), and the second half of (d) are not formalized.

## Definitions that the statements rely on

Lean checks the proofs. Whether the statements say what the document says has to be read off these definitions:

- `expSum P p` (`Basic.lean`): the function `x ↦ ∑ j, P j x * exp (p j x)` with complex polynomials `P j`, `p j`.
- `gaussians`, `gaussiansD d` (`Gaussian.lean`, `Multi.lean`): `exp (a x² + b x)` with `Re a < 0`, and `exp (xᵀ A x + bᵀ x)` with `A` symmetric and `Re A` negative definite.
  The document writes `½ A` for this `A`.
- `dictSums 𝒜 k` (`Sums.lean`): the elements of `L²` that are linear combinations of `k` functions of the set `𝒜`. Coefficients may be zero.
- `approxCost G ψ ε`, `fidelityCost G ψ ε` (`Sums.lean`): the least `k` for which some element of `G k` reaches the accuracy `ε`, with values in `ℕ∞`; the value is `⊤` if there is no such `k`. `fidelityCost` only considers unit vectors.

## Build

1. Install [elan](https://github.com/leanprover/elan), the Lean version manager.
2. In this directory, run `lake exe cache get` to download the compiled Mathlib (several GB).
3. Run `lake build`.

`Check.lean` prints the axioms that the theorems above use. The versions are pinned: Lean 4.35.0 (`lean-toolchain`) and Mathlib v4.35.0 (`lake-manifest.json`).

## Check the proofs with other checkers

The Lean 4.35.0 toolchain contains six programs that check exported proofs. `leanchecker` and `leanchecker-paranoid` use Lean's own kernel; `lean4lean`, `nanoda`, `con-leche` and `con-ron` are separate implementations.
On Linux with bubblewrap, `lake check --paranoid` builds the project, exports it and runs all six. That command has not been run for this project.
On other systems, build the project, export the theorems listed in `Check.lean` with everything they depend on, and run the checkers on the export (bash). Each checker exits with status 0 if it accepts the export:

```
BIN="$(lean --print-prefix)/bin"
lake env "$BIN/leanexport" GaussianClosure.Density -- $(sed -n 's/#print axioms //p' GaussianClosure/Check.lean) > closure.ndjson
"$BIN/leanchecker" --from-export closure.ndjson; echo "leanchecker: exit status $?"
"$BIN/leanchecker-paranoid" --from-export closure.ndjson; echo "leanchecker-paranoid: exit status $?"
"$BIN/lean4lean" --import closure.ndjson; echo "lean4lean: exit status $?"
"$BIN/con-leche" --verified closure.ndjson; echo "con-leche: exit status $?"
"$BIN/con-ron" --verified closure.ndjson; echo "con-ron: exit status $?"
"$BIN/nanoda_bin" nanoda.json; echo "nanoda: exit status $?"
```

with this `nanoda.json`:

```json
{"export_file_path": "closure.ndjson", "use_stdin": false, "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
 "unpermitted_axiom_hard_error": true, "nat_extension": true, "string_extension": true}
```

## Record of checks

| Date | Check | Result |
|---|---|---|
| 2026-12-25 | `lake build`, Windows 11, all files | Completed without errors. No `sorry` in the sources |
| 2026-12-25 | Axioms of the 17 theorems listed in `Check.lean` (all theorems named in the table above, including `ae_zero_or_ae_ne_zero`) | All 17 use only `propext`, `Classical.choice` and `Quot.sound`, the standard axioms of Lean |
| 2026-12-25 | The six checkers above on the export of the 17 theorems with everything they depend on (44,655 theorems and the definitions they use), Windows 11 | All six accept. The export contains no axioms other than `propext`, `Classical.choice` and `Quot.sound` |
| 2026-12-25 | The same six checkers on the export with the proof of `GaussianClosure.stepL.eq_1` replaced by the proof of `instIsEmptyFalse` | All six reject it |
