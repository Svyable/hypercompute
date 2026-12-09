# Hypercompute — impossibility of 3+1D hypercomputation, formalized

One repo for the whole lane (not one repo per target): the targets share definitions
(Turing machines, circuits, measure, complexity classes) and one CI / axiom audit.
Lane master doc: `~/workspace/hypercompute/HYPERCOMPUTE.md` (also copied to
`research/` here).

## Verdicts (Dec 8, 2026; see `research/HYPERCOMPUTE.md` for evidence)

Hutchison's "Octonionic Reality" Paper VI, Theorem 11, claims four channels close 3+1D
hypercomputation. None holds: Malament–Hogarth **REFUTED** as a general closure
mechanism (Etesi–Németi 2002; the paper's Lean theorem assumes the blueshift threshold),
supertasks / accelerated TMs **GAPPY** (Jordan 2017), oracle machines **GAPPY**
(physical-oracle existence is assumed, not argued), unsteered randomness **GAPPY**
(Ω is MLR and ≡_T 0′). The pure-computability content is one correct restatement of
de Leeuw–Moore–Shannon–Shapiro 1956, one trivial Tarski corollary (Th(𝕆)), one
triviality about relative computability, and one category error. No genuinely new
computability theorem in the paper.

## Targets (ranked by leverage)

- **H1 — MH-REDUCTION** (written reduction, `research/MH-REDUCTION.md`): Thm 11(iv)
  reduces to a false lemma. The paper's MH half is vacuous by scope (globally
  hyperbolic spacetimes contain no MH points by definition) and its blueshift mechanism
  fails for the flagship Kerr design.
- **H2 — Q-HALT**: no uniform quantum circuit family decides the halting problem.
  Flipped by the Feynman path-sum simulation lemma. Anthropic `formal-math/lattices`
  (verified real, Nov 30 2026) already defines a quantum word-RAM + P/BPP/PSPACE/BQP
  in 63 theorems — the definitional bulk exists; restate Q-HALT in that model.
- **H3 — Density–majority lemma**: formalize DMSS 1956 properly (cylinders + measure +
  oracle machines); the paper's Lean proves only the >1/2 arithmetic fragment.
- **H4 — Deutsch fixed point**: classical version (finite functional-graph cycle lemma)
  is `Hypercompute/Cycle.lean`; quantum version needs Brouwer (absent from Mathlib,
  exists in external Lean: Scarf arXiv:2607.05987, LeanEconomics Thm 17.3) or an
  eigenvalue-1 linear-algebra route.
- **H5 — P_CTC ⊆ PSPACE** (AW Lemma 1, flipped by the cyclic-string lemma).
- **H6 — Oracle-presentation lemma**: define the 7D boundary as an oracle with a
  read-out (definition-first; without it claim (c) is empty).
- **H7 — Th(𝕆) language pin + interpretability lemma** (ring language: Tarski corollary).
- **H8 — 3-body Pour-El–Richards noncomputability**: the only genuinely-novel opening
  adjacent to the lane; NOT the paper's claim.
- **H9 — BQP ⊆ PSPACE, AW Thm 4, full AW**: moonshots, queued behind H2/H5.

Build order: H4-classical → H5 → H2 → BQP ⊆ PSPACE.

## Status

- `Hypercompute/Cycle.lean`: `exists_periodic_point` — every self-map of `Fin N` has a
  periodic point. **PROVED Dec 8, 2026**: exit 0, axiom audit `[propext,
  Classical.choice, Quot.sound]` only, 0 sorry.
- Everything else: specs only, no proofs. Nothing here counts as proved without Lean
  exit 0 + standard axioms.

## Toolchain

Lean v4.35.0-rc2, Mathlib rev 0653561 (Sven's pin). CI: `lake build` + sorry gate.
