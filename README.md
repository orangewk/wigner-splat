# wigner-splat

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.21387212.svg)](https://doi.org/10.5281/zenodo.21387212)
[![Preprint](https://img.shields.io/badge/preprint-10.5281%2Fzenodo.21457048-blue)](https://doi.org/10.5281/zenodo.21457048)
[![Theory note](https://img.shields.io/badge/theory%20note-10.5281%2Fzenodo.21698699-blue)](https://doi.org/10.5281/zenodo.21698699)
[![Limits of Gaussian sums](https://img.shields.io/badge/limits%20of%20Gaussian%20sums-10.5281%2Fzenodo.25620150-blue)](https://doi.org/10.5281/zenodo.25620150)
[![Number of Gaussians](https://img.shields.io/badge/number%20of%20Gaussians-10.5281%2Fzenodo.25659019-blue)](https://doi.org/10.5281/zenodo.25659019)
[![Parity in Gaussian scattering](https://img.shields.io/badge/parity%20in%20Gaussian%20scattering-10.5281%2Fzenodo.25869821-blue)](https://doi.org/10.5281/zenodo.25869821)

**Constructively physical Gaussian representations for continuous-variable quantum-state tomography.**

`wigner-splat` is a reproducible research prototype for fitting homodyne
measurements without making a truncated Fock density matrix the primary model.
It began from a Gaussian-splatting view of the Radon projections of a Wigner
function, and now also contains constructively physical $\rho = BB^\dagger$
models with closed-form homodyne likelihoods and analytic gradients.

> **Research status.** This is preliminary research software, not a claim of a
> universally superior tomography method. The repository preserves negative
> results, scope limits, and the exact experiments behind every headline below.
> The complete chronological research narrative is available in
> [Japanese](README.ja.md).

<p align="center">
  <img src="experiments/14_gkp_rank/gkp_rank_marginals.png" width="78%" alt="Measured GKP homodyne marginals and physical-model reconstructions" />
</p>

## Highlights

- **Real measured data.** On the public propagating-light GKP homodyne dataset
  (Konno *et al.*, Science 2024), a 92-parameter physical model **ties the
  test-selected full-rank MLE frontier (255 parameters) at
  confidence-interval resolution**
  ([experiment 18](docs/research-log.md#2026-07-16--rank-saturation-on-the-gkp-data-the-frontier-gap-closes-experiment-18-issue-40)).
- **A recorded out-of-family win.** On a synthetic full-rank thermal-noise
  target, the loss-channel-composed rank-2 model fitted blind reached fidelity
  0.923 against 0.898 for a converged full-rank MLE with ~2.6×10⁵ parameters
  (experiment 19) — and the target is **provably outside the model family**:
  experiment 20 shows analytically that no efficiency and no finite rank can
  represent it exactly, while best approximations stop ≈2–3×10⁻³ short at
  the largest scored cutoff (n = 12).
- **An honest scaling story.** One mode: MLE is faster. Two modes: statistical
  tie at ~1/7.4 the compute. Three modes: the signed-splat score is not
  physical fidelity (non-PSD) and the repository says so.
- **Falsification-first records.** The formal gates and later experiments
  pre-declare their protocols and falsification conditions before running
  (the earliest experiments were exploratory and are recorded as such);
  negative results, scoring corrections, and superseded logs are all kept in
  the [research log](docs/research-log.md).

## Visual demos: signed splats as a medium

The repository's signed (negative-weight) splats also work as a visual medium
on ordinary 3D Gaussian-splatting scenes — negative splats subtract light
instead of occluding, which enables effects that are difficult to express
with ordinary non-negative-alpha 3DGS compositing.

Three 12-second animated-camera videos (players below; the archived files live
in [`experiments/22_signed_splat_demo/media/`](experiments/22_signed_splat_demo/media/)):

**Eraser** — an invisible sphere honestly erases the object, revealing what
was actually scanned behind it
([file](experiments/22_signed_splat_demo/media/cc0-cactus-eraser-orbit.mp4)):

https://github.com/user-attachments/assets/6835fc8d-9b9a-4791-b74f-875ffac7a88b

**Dark flashlight** — a beam of darkness: a cone filled with low-alpha
negative splats
([file](experiments/22_signed_splat_demo/media/cc0-cactus-dark-flashlight-orbit.mp4)):

https://github.com/user-attachments/assets/3d02224f-cc79-4982-a678-6835463c4405

**Annihilation** — the object meets its negative copy and the overlap cancels
to nothing
([file](experiments/22_signed_splat_demo/media/cc0-cactus-annihilation-orbit.mp4)):

https://github.com/user-attachments/assets/93ccf81a-af23-4a8a-90f1-54a882260d91

See [experiments/22_signed_splat_demo/](experiments/22_signed_splat_demo/) for
code, provenance (CC0 cactus scene), and prior-art notes (negative Gaussians
appear in NegGS, arXiv:2405.18163, for reconstruction quality; here they are
used expressively).

## What is being explored

Homodyne tomography observes one-dimensional quadrature marginals at local
oscillator phases. The project investigates two related but distinct
representations:

1. **Signed anisotropic Gaussian mixtures ("splats").** A closed-form,
   differentiable Radon forward model fits Wigner-function marginals. Signed
   weights can express Wigner negativity, and gradient-driven birth, splitting,
   and pruning adapt the mixture.
2. **Physical Gaussian-ket mixtures.** Finite mixtures of displaced and squeezed
   product kets are fitted by per-sample likelihood. Their $BB^\dagger$
   construction guarantees a positive-semidefinite density operator; loss and
   finite-rank extensions model mixed states.

The 3D Gaussian-splatting analogy is useful because a camera view corresponds to
a homodyne phase, splatting corresponds to a phase-space Gaussian primitive, and
rendering corresponds to a Radon projection. It is an origin and an experimental
representation—not a claim that computer-vision 3DGS itself solves quantum
tomography.

## Evidence at a glance

### Synthetic multimode tests

The signed-splat track was tested against iterative $R\rho R$ maximum
likelihood estimation (MLE) on simulated cat states at matched shot budgets.

| Setting | Observed result | Scope limit |
| --- | --- | --- |
| 1 mode | Splat has slightly higher score, but MLE is about 2x faster. | No computational advantage at this scale. |
| 2 modes | Fidelity is statistically indistinguishable across 20 paired seeds; splat uses about 1/7.4 of the measured compute. | Requires full cross-mode covariance; separable splats fail. |
| 3 modes | A signed-splat run reached a higher Wigner-overlap score in about 15 s while the 512-dimensional MLE run did not converge within 900 s. | This score is not state fidelity when the reconstruction is non-PSD. It is not a physical-tomography win. |

The physical $BB^\dagger$ track resolves the PSD issue by construction. Its
early synthetic high-fidelity results were **in-family existence results**, and
a fair Fock-ket comparison showed that its main demonstrated advantage is
compactness and speed, not a general fidelity advantage. A held-out full-rank
gate (experiment 19) later recorded **blind held-out performance above a
converged full-rank MLE**: on a thermal-noise lossy cat that no finite-rank
ket mixture contains, the loss-channel-composed rank-2 model reached fidelity
0.923 against the MLE's 0.898 with roughly 110 real parameters — while the
pure-detection ket mixtures landed almost exactly on their rank-capacity
ceilings. A non-inclusion analysis (experiment 20) then settled the family
boundary: for **no** efficiency does the target admit a finite-rank pre-image
(proven analytically across the whole efficiency range, with a validated
numerical scan as corroboration), so the target is **strictly outside the
winning family** and the exp19
record is one instance of blind performance on a genuinely out-of-family
target. The boundary is thin, however: a direct best-approximation study
found the family approaches the target to ≈2–3 × 10⁻³ in 1 − F at the
largest scored cutoff (n = 12; one-mode best-found values, still increasing
slowly with cutoff — upper bounds on its true distance), so
exp19's larger blind gap is a fit- and data-budget effect, not the family
boundary. A robustness sweep (experiment 21) then repeated the blind
comparison across three data seeds and a 4x range of noise strength: the
pre-declared verdict holds on **all five configurations** (representative
lossy fidelity 0.893–0.949 vs MLE 0.815–0.936), with no exp16-style basin
collapse in any of the fifteen fits. The MLE opponent inherits exp19's
900-second budget and met its convergence criterion on only two of the five
configurations, so exp21 demonstrates robustness against an equal-budget
full-rank MLE; the margins over the three unconverged baselines are not
guaranteed to survive further MLE optimization. Still one target class and
exploratory; universal claims remain unwarranted. See the
[research log](docs/research-log.md) and [prior-art survey](docs/prior-art-survey.md)
for the evidence and comparisons.

### Public homodyne data: GKP states

On the public propagating-light GKP homodyne dataset from Konno *et al.*
(Science 2024; [Dryad DOI](https://doi.org/10.5061/dryad.t76hdr86j)), a pure
physical model initially lost clearly to full-rank MLE. Adding a physical loss
channel and rank-two squeezed-ket model improved held-out likelihood and, in a
matched-degree-of-freedom control, outperformed a rank-one model of comparable
capacity.

A rank-saturation study (experiment 18) then walked the remaining gap down:
the rank curve saturates at R = 4–5, warm starts rule out under-optimization,
and matched-degree-of-freedom controls at two frontier points attribute each
gain to rank rather than parameter count. At rank 4 (92 real parameters) the
physical model **ties the empirical MLE frontier at confidence-interval
resolution on both reshuffles** (conditional 95% CIs [−0.00002, +0.00020] and
[−0.00017, +0.00003] nats per held-out sample against the test-selected
frontier best at 255 parameters). Earlier rounds' recorded losses
(experiments 12–14) stand in the log. These analyses remain exploratory—the
splits reuse the same observations, the MLE opponent is test-selected, and a
tie at CI resolution is not preregistered confirmation.

<p align="center">
  <img src="experiments/18_gkp_saturation/gkp_saturation_frontier.png" width="78%" alt="Held-out NLL versus degrees of freedom for physical models and MLE, ranks 1 through 5" />
</p>

The figures and their full protocols are in
[`experiments/14_gkp_rank`](experiments/14_gkp_rank) /
[`experiments/18_gkp_saturation`](experiments/18_gkp_saturation) and the dated
research-log entries
([exp14](docs/research-log.md#2026-07-14--rank-freedom-on-real-data-exploratory-rank-hypothesis-test-experiment-14-issue-40),
[exp18](docs/research-log.md#2026-07-16--rank-saturation-on-the-gkp-data-the-frontier-gap-closes-experiment-18-issue-40)).

### Public homodyne data: broadband non-Gaussian states

A second public homodyne dataset — Kawasaki *et al.* (Nature Communications
2024; [Dryad DOI](https://doi.org/10.5061/dryad.9p8cz8wqn)) — is analysed in
[`experiments/32_kawasaki_data`](experiments/32_kawasaki_data). The acquisition
contract, loader, split, convention arms, models, and classification vocabulary
were fixed and independently reviewed at pinned SHAs before any quadrature value
was read.

Its numerical outcomes are deliberately not restated on this page. The sole
authoring location is
[`pump_results.json`](experiments/32_kawasaki_data/pump_results.json); the
result block in
[`experiments/32_kawasaki_data/README.md`](experiments/32_kawasaki_data/README.md)
is generated from that artifact and checked against it by test. Interpretation
boundaries and the status vocabulary live in
[`protocol.md`](experiments/32_kawasaki_data/protocol.md) §3 and §5, and the
routing, provenance, and review history are recorded in the dated research-log
entry
([exp32](docs/research-log.md#2026-08-25--experiment-32-kawasaki-pump-series-packet-pointer-entry)).

## Reproduce

The repository is intentionally lightweight. For the core synthetic experiment:

```bash
pip install numpy matplotlib pytest
python -m pytest tests/ -q
python experiments/01_cat_state/run.py
```

Experiment directories contain their own scripts, committed output logs, and
where applicable the generated figures. The public GKP dataset is included with
its source README and attribution under `experiments/12_gkp_data/data/`.

## Repository map

```text
wigner_splat/   forward models, fitters, physical Gaussian-ket models, and MLE baselines
experiments/    reproducible synthetic and public-data experiments
tests/          numerical and physical-consistency tests
formal/         Lean 4 proofs of theorems on sums of Gaussians: their limits and the number of terms
docs/           research log, surveys, and reproducibility notes
```

## Prior work and novelty boundary

This project builds on, rather than replaces, several lines of work:

- 3DGS-style differentiable Radon tomography:
  [R2-Gaussian](https://arxiv.org/abs/2405.20693) and
  [X²-Gaussian](https://arxiv.org/abs/2503.21779)
- Gaussian representations of Wigner negativity:
  [Kenfack *et al.* (2004)](https://arxiv.org/abs/physics/0304029) and
  [Tosca *et al.* (2025)](https://arxiv.org/abs/2507.14076)
- Homodyne tomography and physical optimization:
  [Strandberg (2022)](https://arxiv.org/abs/2202.11584) and
  [Gaikwad *et al.* (2025)](https://arxiv.org/html/2503.04526v1)

The narrow signed-splat research question is whether those two first lines can
be combined as an inverse problem on measured homodyne data. The physical
Gaussian-ket track has a different prior-art boundary and should not inherit that
novelty claim. The [prior-art survey](docs/prior-art-survey.md) records both
boundaries and their remaining risks.

## Citation and license

A short preprint summarizing the research record is published on Zenodo:
W. Kawashima, *Compact physical Gaussian-ket models for homodyne
quantum-state tomography* (2026),
[DOI: 10.5281/zenodo.21457048](https://doi.org/10.5281/zenodo.21457048)
(concept DOI — resolves to the latest version; source and build under
[`docs/preprint/`](docs/preprint/)).

The theory companion to that preprint is published separately as a working
paper: W. Kawashima, *Zero-counting lower bounds and measured K–ε curves for
approximate Gaussian rank* (2026),
[DOI: 10.5281/zenodo.21698699](https://doi.org/10.5281/zenodo.21698699)
(concept DOI; source, PDF, and submission metadata under
[`docs/kepsilon-note/`](docs/kepsilon-note/)). It states the certified
lower-bound theorems for a restricted dictionary and the measured K–ε curves;
the GKP robust-zero census in it is numerically supported, not
computer-certified.

A third paper treats sums of at most k Gaussians whose widths, centres, and
coefficients are all free: W. Kawashima, *Limits of sums of k Gaussians with
variable widths* (2026),
[DOI: 10.5281/zenodo.25620150](https://doi.org/10.5281/zenodo.25620150)
(concept DOI; the record contains the paper and Lean 4 proofs of its theorems,
except the one for k ≤ 3 in one variable). It describes the functions that such
sums approximate to arbitrary accuracy, and gives a condition under which no
fixed k suffices. The theorems, the proofs, and the Lean code were produced by
language models; no human expert has checked the proofs. The development is in
[issue #135](https://github.com/orangewk/wigner-splat/issues/135) and
[PR #178](https://github.com/orangewk/wigner-splat/pull/178).

A fourth paper bounds the number of Gaussians from below: W. Kawashima, *The
number of Gaussians needed to approximate a jump* (2026),
[DOI: 10.5281/zenodo.25659019](https://doi.org/10.5281/zenodo.25659019)
(concept DOI). For a function of one variable with a jump, in the function or
in a derivative, a sum of k Gaussians with free complex widths, centres, and
coefficients has an L¹ error of at least exp(−C k^(2/3) log(2k) − K) near the
jump. A small relative L² error ε therefore needs at least
c (log(1/ε) / log log(1/ε))^(3/2) Gaussians. These two results, Theorem 1.1 and
Corollary 1.2, have Lean 4 proofs in
[`formal/gaussian-count/`](formal/gaussian-count/README.md); the other results
of the paper are not formalized. The theorems, the proofs, and the Lean code
were produced by language models; no human expert has checked the proofs.

A fifth paper studies what one particle can record about two others that pass
it, when all particles repel each other with the same Gaussian potential:
W. Kawashima, *Separation of individual and parity information in Gaussian
scattering* (2027),
[DOI: 10.5281/zenodo.25869821](https://doi.org/10.5281/zenodo.25869821)
(concept DOI; the record contains the paper and a ZIP file with its source, the
programs that produced its numerical values, and their stored outputs). Two
bits are encoded in the transverse positions of two particles, and a third
particle, the relay, is passed by both in turn. In the limit of large masses
each passage multiplies the wave function by a phase. For the model in which
the two phases act on the relay in direct succession, the paper proves an
inequality which shows that the relay alone cannot both record whether the two
bits are equal and forget which of the two pairs of equal bits was present,
while the five transverse lengths of the configuration are bounded. It then
gives two configurations in which a further particle passes the relay
afterwards. In the limit of large masses the reduced state of this particle is
exactly the same for the two equal inputs, and likewise for the two unequal
inputs, and whether the inputs are equal can be read from it with a probability
of error that tends to 0 as the repulsion becomes strong. For finite masses,
and under a stated condition on the mass and the strength of the repulsion, the
paper bounds the distance of the wave function from this limit. These are
statements about a model; the paper gives no estimate of what an experiment
would need. The mathematical content, the text, and the programs were produced
by AI systems in sessions directed by the author; no human expert has checked
the proofs, they have not been formalized, and the paper does not claim that
the results are new. The work is tracked in
[issue #200](https://github.com/orangewk/wigner-splat/issues/200).

If this software or its research record is useful, please cite it using
[`CITATION.cff`](CITATION.cff). The exact archived `v0.1.0` release is
[DOI: 10.5281/zenodo.21387212](https://doi.org/10.5281/zenodo.21387212).
The [concept DOI](https://doi.org/10.5281/zenodo.21387211) always resolves to
the latest archived version and is not the citation for this fixed release.
The code is released under the [MIT License](LICENSE).

Small support for compute and agent time will be welcome once a sponsorship link
is configured; citations and careful technical feedback are already valuable.
