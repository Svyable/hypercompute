# Attack H1 — MH-REDUCTION: Theorem 11(iv) reduces to a false lemma

Status: WRITTEN-ONLY reduction (first-class deliverable per the method). Not Lean-checked;
the rebuttal needs GR in Lean, which does not exist. The Lean theorem criticized here
was read firsthand as text (`ThermodynamicsAndFoundations.lean:1439`, copies in
`~/workspace/hypercompute/paper-extraction/`). Literature claims below were verified
firsthand by worker 1X2 (see `../channels/CHANNELS.md` for the full survey and source
list); the scope-vacuity argument (§3) is the coordinator's own, from 1X1's exact
extraction of the theorem statement and scope remark.

## 1. The claim (exact, full edition)

Theorem 11 (`thm:no_3d_hypercomputation`, `oct_full.tex` L1130–1204) assumes "Axioms O1–O4,
non-collapsed globally hyperbolic vacuum-bandwidth closure (u(R) = R_s/R < 1, lapse
α(r) = √(1 − u(r)) > 0), and the hypotheses of Theorems [CTD], [Kolmogorov–Landauer],
[Planck-aperture portal], [Martin-Löf selection], and [Gödel completeness]", then claims
no 3+1D physical architecture on finite non-collapsed domains over finite proper time can
decide any non-computable total language. Channel (iv):

> "Relativistic Malament–Hogarth spacetime supertasks excluded by global hyperbolicity
> and blueshift bandwidth collapse. No globally hyperbolic spacetime contains an M-H
> point, and every M-H point lies on or beyond the Cauchy horizon H⁺(S) of any spacelike
> initial-value slice S to the past of γ₁ … lying outside globally hyperbolic
> non-collapsed 3+1-dimensional spacetime; second, in causally well-behaved M-H
> backgrounds exhibiting divergent photon blueshift approaching H⁺(S), vacuum-bandwidth
> closure … converts unbounded blueshifted late-time signal energy into local kugelblitz
> horizon collapse before an infinite-step supertask readout can cross."

The paper's Lean counterpart, `malament_hogarth_blueshift_horizon_collapse`
(`ThermodynamicsAndFoundations.lean:1439`), read firsthand:

```lean
theorem malament_hogarth_blueshift_horizon_collapse
    {c G R Eemit β : ℝ}
    (hc : 0 < c) (hG : 0 < G) (hR : 0 < R) (hE : 0 < Eemit)
    (hβ : c ^ 4 * R / (2 * G * Eemit) ≤ β) :
    let u : ℝ := 2 * G * (β * Eemit) / (c ^ 4 * R)
    1 ≤ u ∧ 1 - u ≤ 0
```

i.e. **if** the blueshift factor β is past the threshold `c⁴R/(2GE_emit)`, **then** the
load u ≥ 1. Pure arithmetic. The threshold hypothesis is assumed, not derived; there is
no spacetime / global-hyperbolicity content in the formalization.

## 2. The reduction

Thm 11(iv), as a closure of PHYSICAL Malament–Hogarth hypercomputation, is the
conjunction of two moves:

- **(A) Scope exclusion.** MH points lie outside globally hyperbolic non-collapsed
  spacetime, which the theorem assumes (scope boundary (1): "exotic naked Cauchy
  horizons excluded"). Within the assumed class, "no globally hyperbolic spacetime
  contains an M-H point" is a standard theorem — essentially definitional.
- **(B) Blueshift mechanism.** For MH designs outside the assumed class, divergent
  photon blueshift approaching the Cauchy horizon converts unbounded late-time signal
  energy into kugelblitz collapse before readout.

The reduction: **Thm 11(iv) closes MH hypercomputation ⟺ (A′) the scope exclusion is
non-vacuous for the designs that matter, AND (B′) the blueshift premise holds for every
MH design.** Both conjuncts fail.

## 3. Conjunct (A′) fails: the scope exclusion is vacuous for the interesting case

The flagship MH designs — Kerr (Etesi–Németi 2002) and the Reissner–Nordström / AdS
family — are precisely spacetimes with Cauchy horizons, i.e. precisely the spacetimes
scope boundary (1) excludes. The theorem therefore says nothing about the designs that
constitute the actual MH threat: it rules out MH hypercomputation in spacetimes where MH
is already impossible by definition, and is silent on spacetimes where MH points exist.
A closure that excludes its target by assumption is not a closure. The only part of (iv)
that could speak to the real designs is (B) — which is where the mechanism has to carry
the whole weight.

## 4. Conjunct (B′) fails: the blueshift premise does not hold for the flagship Kerr design

Worker 1X2, reading Etesi–Németi 2002 (arXiv:gr-qc/0104023v2, §4) firsthand:

- A finite yes/no signal carries FINITE received energy (Burko–Ori). The divergence the
  paper's mechanism needs assumes infinite-duration signalling.
- The Kerr inner horizon is a WEAK singularity (Ori): tidal distortion ≤ 10⁻⁵⁵ — the
  receiver is not destroyed.
- Both the computer's and the observer's worldlines are GEODESICS — no infinite
  acceleration / infinite fuel is needed.
- Andréka, Németi & Székely 2011 (arXiv:1105.0047) add a wormhole-CTC design advertised
  as blueshift-free.

So the premise "backgrounds exhibiting divergent photon blueshift" does not hold for the
best-known MH design: the blueshift does not diverge in the way the mechanism requires,
because the signal is finite. The paper's Lean theorem is the conditional "β past
threshold → collapse"; the literature shows the antecedent is false for Kerr. A conditional
with a false antecedent for the flagship case closes nothing.

## 5. Verdict

**Thm 11(iv) is REFUTED as a general closure mechanism.** The theorem's MH half is
either vacuous (scope) or conditional on a premise the flagship design does not satisfy
(mechanism). Channels (i)–(iii) cannot carry the theorem on their own: (i)'s cap is
evaded by Jordan's construction, (iii)'s cap is quantitative rather than existential,
(ii)'s reduction is asserted rather than proved (see `../channels/CHANNELS.md` and
`../HYPERCOMPUTE.md`). The headline closure of Theorem 11 does not go through.

## 6. What would repair it (for the paper)

The most leveraged repair is a **quantum-gravity-based MH closure**: evaporation /
horizon instability / Planck-time measurement limits — the concessions Etesi–Németi
themselves make. That is a different argument from the classical blueshift mechanism,
and it is not in the paper. The second repair route is a proved information-density step
bound defeating Jordan (for channel (i)). Either would be a genuine contribution; neither
is a patch to the existing Lean theorems, which formalize only the arithmetic cores.

## 7. What is NOT claimed here

- This does not prove MH hypercomputers are physically realizable. Kerr MH designs
  face their own open problems (astrophysical realizability, stability of the inner
  horizon under perturbations, the strong cosmic censorship debate). The claim is
  narrower: the paper's closure argument does not rule them out.
- This is a written-only reduction, not a Lean theorem. Formalizing the rebuttal would
  need GR in Lean (Lorentzian geometry, Kerr metric, geodesics, blueshift) — none of
  which exists in Mathlib. The formalizable fragment is nil; the reduction is the
  deliverable.
