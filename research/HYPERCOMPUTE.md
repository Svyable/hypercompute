# HYPERCOMPUTE — hypercomputation impossibility targets

Coordinator lane, opened Dec 8, 2026 (~7:28pm CT) on Sven's call: "Take all the
hypercomputation impossibility targets further — this is a rich vein."
Follows the Octonionic Reality assessment delivered the same evening.

## Source material (already verified firsthand by the parent conversation)

- Luke Hutchison, "Octonionic Reality", Paper VI of 6, repo `github.com/lukehutch/gr-qc`,
  directory `06_octonionic_reality/`. Paper claims:
  - **Theorem 11** — impossibility of 3+1D hypercomputation via four closed channels:
    (1) Malament–Hogarth spacetimes (blueshift → kugelblitz collapse);
    (2) infinite-time / accelerated Turing machines (supertasks);
    (3) oracle machines with physical oracles;
    (4) unsteered randomness reducing to Turing-computable majority cylinders.
  - **Theorem 2** — Church–Turing–Deutsch equivalence: computation is
    Turing-equivalent, quantum randomness yields no hypercomputational power.
  - **Theorem 9** — Th(𝕆) decidable.
  - Unbounded Kolmogorov complexity computable relative to a static 7D continuum
    boundary but gravitationally self-censored in 3+1D; 3-body chaos / qubit→qutrit
    threshold.
- Paper VI Lean files: 4,909 lines, 146 proofs, 0 sorry at text level, toolchain
  v4.36.0; 682-check Python suite. Neither was built/run by us. Repo has no CI.
  Copies of the four leaf Lean files + READMEs were in `/tmp/oct-reality/` (ephemeral).

## Method

Sven's discipline (AGENTS.md): scan wide, concentrate where one lemma flips the
outcome. Lamport spec-first (no proof work until the spec is exact). Alpöge
definition-first (if the right definition doesn't exist, build it). ulam.ai
truth-first (Lean is the arbiter: exit 0 + standard axioms; traces, not claims).
Rank by leverage, not ease. Novel over formalization-only. Full solutions and
reductions, not fragments; a reduction is a first-class deliverable.
Pipeline per target: scan → spec → define → attack → concentrate → certify → reduce.

## Hard limits

- Read text only. Do NOT run, build, test, or import code from lukehutch/gr-qc or
  any other external repo. No execution of external code without Sven's plain-words
  go-ahead.
- No merges without green CI + Sven's tap. No Palomar submissions, no PRs on other
  people's repos, no external messages/emails, no money. All Sven's per-action call.
- Nothing counts as proved without Lean exit 0 + standard axioms, or an explicit
  labelled written-only status. Do not present the paper's claims as our verdicts.

## Workers (dispatched Dec 8, 2026, evening)

- `paper-extraction/` — 1X1: exact Thm 11 / Thm 2 / Thm 9 statements from paper text
  + Lean counterparts. → `EXTRACTION.md`
- `channels/` — 1X2: each of the four channels vs the literature; verdict
  holds / gappy / refuted. → `CHANNELS.md`
- `computability/` — 1X3: majority-cylinder claim, Th(𝕆) decidability (Tarski +
  interpretability), 7D-boundary Kolmogorov claim. → `COMPUTABILITY.md`
- `quantum-ctc/` — 1X4: quantum/CTC formalization targets (Aaronson–Watrous etc.).
  → `QUANTUM-CTC.md`
- `attack/` — concentration phase: top 1–2 targets attacked (after ranking).

## Worker status

- 1X3 computability — DONE Dec 8, 19:33 CST. `computability/COMPUTABILITY.md`.
  Verdicts (written-only, text-level): (a) majority cylinders TRUE/TRIVIAL as maths
  (de Leeuw–Moore–Shannon–Shapiro 1956 + Sacks), GAPPY as formalization — Lean proves
  only the >1/2 arithmetic fragment, no cylinders/measure/oracles in the files;
  blanket "MLR oracles don't compute 0'" is FALSE (Kučera–Gács). (b) Th(𝕆) TRUE/TRIVIAL
  in the ring language via Tarski RCF + interpretability in ℝ; FALSE with ℕ added,
  OPEN with exp; no Lean coverage. (c) 7D-boundary Kolmogorov TRIVIAL as relative
  computability (any oracle ≥_T 0' computes K), GAPPY as physics — deg_T(boundary) ≥ 0'
  undefended, no oracle/read-out defined. (d) 3-body chaos NOT A COMPUTABILITY CLAIM.
  Genuinely novel computability result: none. Ranking by novelty: (a) > (b) > (c) > (d).
  Caveat: paper statements taken from README-paper.md; revisit (a)/(b) if 1X1 finds a
  pinned language for Th(𝕆) or a definition of "majority cylinder" in the full text.
- 1X4 quantum-CTC — DONE Dec 8, 19:33 CST. `quantum-ctc/QUANTUM-CTC.md`.
  Ranked formalization targets: (1) Q-HALT — no uniform quantum circuit family
  decides the halting problem (flipped by the Feynman path-sum simulation lemma);
  (2) Deutsch fixed point — every CPTP map has a fixed density matrix (finite-graph
  version easy; quantum version medium, needs Brouwer — reported absent from Mathlib —
  or an eigenvalue-1 route); (3) P_CTC ⊆ PSPACE (AW Lemma 1, flipped by the
  cyclic-string lemma). Paper's Lean has NO quantum/CTC material: "quantum" never
  occurs in any .lean file; zero hits for CTC/Deutsch/Aaronson/Watrous/BQP/PSPACE;
  Thm 2 has no Lean counterpart; Thm 11's Lean footprint is four real-analysis/measure
  lemmas, never assembled into one impossibility statement. Literature settles both
  fronts (BQP ⊆ PP ⊆ PSPACE; D-CTC = PSPACE, AW 2009) — CTCs buy speedup to PSPACE,
  not hypercomputation. Two checks flagged unverified: Brouwer's absence from Mathlib,
  and Anthropic's reported Nov 2026 formal-math/lattices Lean machine model (63 thms)
  — if real, it collapses definitional cost of the top targets.
- 1X1 extraction — DONE Dec 8, 19:34 CST. `paper-extraction/EXTRACTION.md` (61 KB);
  three TeX editions, four Lean files, both READMEs copied into the folder.
  KEY CORRECTION: numbering differs across editions. "Thm 11 = hypercomputation" and
  "Thm 2 = CTD" match the FULL edition only. Th(𝕆) decidability is full Thm 10(i)
  (medium Thm 8(i)); full Thm 9 is the Martin-Löf randomness theorem, NOT decidability.
  The paper's own Thm 11 channel order is (i) closed dynamics/Zeno, (ii) unsteered
  randomness, (iii) steered aiming, (iv) Malament–Hogarth — the brief's order was a
  reordering. Lean gaps (statement-match): NO Lean counterpart for Thm 2 (CTD) or
  Thm 9 (MLR/randomness); Th(𝕆) decidability itself has no Lean counterpart —
  Tarski–Seidenberg is a cited external meta-theorem; Thm 11 has one Lean core theorem
  per channel (no_zeno_supertask_step_cap, probabilistic_majority_cylinder_uniqueness,
  computable_schedule_infinitely_many_blinded_and_kraft_below,
  malament_hogarth_blueshift_horizon_collapse) but no single "no device decides A"
  theorem; Sacks measure-zero (ii-b) has no direct counterpart; Kolmogorov ladder is
  partial in Lean (Tier-3 Cartan limit formalized; four-tier ladder, K^t computability,
  K_TM undecidability, alignment bound not). Glennie/three-body are best-covered.
- 1X2 channels — DONE Dec 8, 19:34 CST. `channels/CHANNELS.md`.
  Verdicts (written-only literature assessment, sources read firsthand): Ch1 MH
  REFUTED (Lean assumes β past threshold; Etesi–Németi 2002: finite yes/no signal
  carries finite energy, Kerr inner horizon a weak singularity, both worldlines
  geodesics; divergence assumes infinite-duration signalling; Andréka et al. 2011
  wormhole-CTC advertised blueshift-free). Ch2 supertasks GAPPY (Jordan 2017:
  steps ≠ orthogonal transitions; ML cap needs an un-stated information-density
  premise; ITTMs a separate non-physical model). Ch3 oracles GAPPY ("no physical
  process instantiates a non-computable oracle" is an assumption; Beggs et al.:
  idealized exact-real experiments-as-oracles exceed TM power up to P/poly;
  turns on open infinite-precision question). Ch4 randomness GAPPY (Ω is MLR and
  ≡_T 0′, so unqualified "randomness gives no power" is false; only Haar-typicality
  saves it, and that is assumed; Lean lemma is trivial majority-vote arithmetic).
  Most important loophole overall: Channel 1 (Kerr MH).
- 1X1 extraction, 1X3 computability, 1X4 quantum-CTC — done (see above).

## Coordinator-verified corrections to worker reports

- **Brouwer in Mathlib — CORRECTED.** 1X4 flagged Brouwer as "reported absent from
  Mathlib". Verified firsthand Dec 8 by grep over the local Mathlib checkout
  (`erdos-1218/.lake/packages/mathlib`): the only "Brouwer" hits are Heyting-algebra
  "Brouwerian" order theory — the fixed-point theorem is ABSENT from Mathlib. BUT it
  HAS been formalized in Lean 4 externally: "Formalizing Scarf, Brouwer, and Nash in
  Lean" (arXiv:2607.05987, 4,768 lines, Scarf → Brouwer → Nash) and
  LeanEconomics/DynamicProgramming Thm 17.3 (proves Brouwer from scratch, notes
  "Mathlib has neither"). So T2-quantum's Brouwer sub-project is an ADAPTATION of an
  existing formalization, not a from-scratch proof — strictly cheaper than 1X4 scoped.
- **Anthropic formal-math/lattices — VERIFIED REAL, with a precision correction.**
  1X4 flagged it unverified. Verified firsthand Dec 8 via `gh api` (read-only):
  `anthropics/formal-math`, folder `lattices/`, published Nov 30, 2026, Apache 2.0,
  research artifact (not maintained). The DEFINITIONS exist: quantum word-RAM machine
  (`CryptoDefs/`, ~1,000 lines) + Turing machines/circuits/classes (`ConsistencyDefs/`),
  with `Machine.P/BPP/PSPACE/BQP`, `TM2.Uniform`, `QCirc`, and the simulation statements
  all present. The 63 bridge theorems (`P_eq`, `BQP_eq`, `circuits_simulate_machine`,
  …) exist as sorry'd statements in `Challenge/Machine.lean`; the proofs are CLAIMED to
  live in `proof/CryptoConsistency/` (deep tree: MachineToTuring, CircuitToMachine, …)
  with `Solution/Machine.lean` importing them and `comparator-machine.json` mapping
  challenge → solution. The bridge proofs themselves are NOT verified firsthand here
  (no proof file read for sorry-freedom, nothing built/run). Full check in
  `quantum-ctc/ANTHROPIC-MACHINE-CHECK.md`. Consequence: H2's definitional bulk exists
  and is reusable, but the bridges are claimed-proved, not verified-proved — verifying
  a sample (`P_eq`, `BQP_eq`, `circuits_simulate_machine`) is H2's immediate next check.
- **Thm 11(iv) scope nuance (coordinator, from 1X1's extraction).** The paper's own
  scope boundary (1) excludes non-globally-hyperbolic spacetimes, and Thm 11(iv)
  itself states "No globally hyperbolic spacetime contains an M-H point". So within
  the theorem's scope MH is impossible BY DEFINITION; the blueshift argument is the
  only part that could speak to MH designs outside the scope — and its premise
  (divergent blueshift) fails for the flagship Kerr design per Etesi–Németi. The
  paper cannot have it both ways: the channel is closed neither by scope (vacuous
  for the interesting case) nor by mechanism (premise fails). This strengthens
  1X2's REFUTED verdict rather than softening it.

## Attack results (Dec 8, 2026)

- **H1 (MH-REDUCTION) — DONE, written-only.** `attack/MH-REDUCTION.md`: Thm 11(iv)
  reduces to a false lemma (scope vacuity + blueshift premise fails for Kerr).
  Reduction, not a Lean theorem (rebuttal needs GR in Lean, which does not exist).
- **H4-classical — PROVED + CI GREEN.** `attack/Cycle.lean` (`exists_periodic_point`):
  exit 0 locally in 4.8s with minimal imports, axiom audit `[propext,
  Classical.choice, Quot.sound]` only, 0 sorry. Repo CI green on head `218319b`
  (run 48208653083, 2m5s, Build + Sorry gate).
- **Repo: `Svyable/hypercompute`, main `218319b`.** One repo for the lane (shared
  definitions, single CI/audit). Toolchain v4.35.0-rc2, Mathlib rev 0653561, manifest
  committed (copied from the 514 work clone — the 820 trap, avoided). CI: lean-action
  `build: false` + `lake exe cache get` + `lake build` + sorry gate on Lean's own
  "declaration uses 'sorry'" warning (NOT a source grep — the first gate failed on
  the word "sorry" inside a doc comment; fixed in 218319b). Two earlier CI failures
  diagnosed and fixed on the record: (1) lakefile default-target name, (2) sorry gate.
- **H2 next check:** verify a sample of Anthropic `proof/CryptoConsistency/` bridge
  proofs (`P_eq`, `BQP_eq`, `circuits_simulate_machine`) for sorry-freedom, then
  restate Q-HALT in the word-RAM model. Vendoring needs Sven's go-ahead.

## Ranked targets

Ranked by leverage, not ease. Novel = the result itself is unknown; formalization-only
= the theorem is known, the machine-checked artifact is new. Every target carries its
spec (exact claim, what proves/strengthens it, what refutes it, the one lemma that
flips it). Numbering correction (1X1): "Thm 11" and "Thm 2" match the FULL edition
only; Th(𝕆) decidability is full Thm 10(i) / medium Thm 8(i); full Thm 9 is the
Martin-Löf randomness theorem. Paper's channel order: (i) Zeno, (ii) randomness,
(iii) steered aiming, (iv) Malament–Hogarth.

### H1 — MH-REDUCTION: Thm 11(iv) reduces to a false lemma (LEVERAGE RANK 1)

- **Exact claim.** The paper's Thm 11(iv) closure of Malament–Hogarth hypercomputation
  rests on two moves: (a) scope exclusion (MH points lie outside globally hyperbolic
  non-collapsed spacetime, which the theorem assumes), and (b) the blueshift mechanism
  (divergent blueshift → kugelblitz collapse before readout). The reduction:
  Thm 11(iv) as a closure of PHYSICAL MH hypercomputation is equivalent to the
  conjunction of "the blueshift premise holds for every MH design" and "scope exclusion
  is not vacuous for the designs that matter". Both fail — see `attack/MH-REDUCTION.md`.
- **What proves/strengthens it (for the paper).** A proved information-density or
  horizon-instability bound that defeats the Kerr design specifically (the concession
  Etesi–Németi themselves make: evaporation / horizon instability / Planck-time
  measurement limits) — i.e. a quantum-gravity-based MH closure, not the classical
  blueshift argument.
- **What refutes it.** Already refuted as a general mechanism: Etesi–Németi 2002
  (finite yes/no signal, finite received energy; Kerr inner horizon weak singularity,
  distortion ≤10⁻⁵⁵; both worldlines geodesics) + Andréka et al. 2011 (blueshift-free
  wormhole-CTC design). The paper's Lean theorem assumes the β threshold rather than
  deriving it (verified firsthand: `malament_hogarth_blueshift_horizon_collapse` is
  pure arithmetic, `β ≥ c⁴R/(2GE_emit) → u ≥ 1`).
- **One lemma that flips it.** The Etesi–Németi finite-signal bound stated against
  the paper's β-threshold hypothesis: for a finite-duration yes/no signal in the Kerr
  MH design, the received energy (hence β) stays finite — i.e. the threshold premise
  is false for the flagship design.
- **Novel vs formalization-only.** Novel as a rebuttal (a precise reduction of a
  published closure claim to a false lemma, with firsthand citations). The Lean
  formalization of the rebuttal is out of reach (it needs GR in Lean); the deliverable
  is the written reduction. **Status: ATTACK IN PROGRESS** (`attack/MH-REDUCTION.md`).

### H2 — Q-HALT: no uniform quantum circuit family decides the halting problem (LEAN RANK 1)

- **Exact claim.** Let `QCirc n` be a finite description of a quantum circuit on n
  qubits over a fixed finite gate set with algebraic/dyadic amplitudes, `uniform : ℕ →
  QCirc` computable with `|uniform n|` polynomially bounded; the family decides
  L ⊆ {0,1}* with bounded error if p_acc(x) ≥ 2/3 on L, ≤ 1/3 off L. Then L is
  decidable. Corollary: no such family decides the halting problem (via Mathlib's
  halting undecidability). Full Lamport spec in `quantum-ctc/QUANTUM-CTC.md` (T1).
- **What proves it.** The Feynman path-sum simulation lemma: 2^h·p_acc(x) = N₊(x) − N₋(x)
  as an exact integer count of computable signed path pairs (see 1X4 § "one lemma").
  Once acceptance probabilities are integer counts, decidability is bookkeeping.
- **What refutes it.** Nothing in the literature — BQP ⊆ PP ⊆ PSPACE is settled
  (Bernstein–Vazirani 1997; Adleman–DeMarrais–Huang 1997). A refutation would require
  a quantum circuit family deciding an undecidable language, i.e. overturning
  quantum complexity theory.
- **One lemma that flips it.** The path-sum simulation lemma.
- **Novel vs formalization-only.** Formalization-only as a theorem; NOVEL as a
  machine-checked artifact (no such Lean statement is known in Mathlib). Feasibility
  was medium-hard — now CHEAPER: Anthropic `formal-math/lattices` (verified real)
  already defines a quantum word-RAM + P/BPP/PSPACE/BQP in 63 theorems. Next step:
  read `Challenge/Machine.lean` to see whether uniformity/halting/simulation are
  already there, and restate Q-HALT in the word-RAM model.
- **Status: SPEC DONE. Machine.lean read DONE Dec 8** (see
  `quantum-ctc/ANTHROPIC-MACHINE-CHECK.md`): definitions verified to exist; bridges
  claimed-proved, not verified-proved. Next check: verify a sample of bridge proofs
  (`P_eq`, `BQP_eq`, `circuits_simulate_machine`) for sorry-freedom, then restate
  Q-HALT in the word-RAM model. Vendoring needs Sven's go-ahead.

### H3 — Density–majority lemma: formalize DMSS properly (channel (ii)(a))

- **Exact claim.** The de Leeuw–Moore–Shannon–Shapiro 1956 majority-vote + Lebesgue
  density argument, with cylinders + measure + oracle machines: if an oracle TM computes
  a total predicate with strict majority probability > 1/2 at every m, the predicate is
  Turing-computable without the oracle; and the Sacks measure-zero side (μ-almost every
  Λ is 2-MLR and forms a minimal pair with 0′). This turns the paper's arithmetic
  fragment (`probabilistic_majority_cylinder_uniqueness`, verified: no oracle machines,
  no S⁶ measure) into the real theorem.
- **What proves it.** DMSS 1956 + Lebesgue density + Sacks 1963, formalized in Lean.
- **What refutes it.** The mathematics is TRUE (1956); the target is the formalization.
  The one falsehood to avoid: blanket "MLR oracles don't compute 0′" is FALSE
  (Kučera–Gács) — only the relativized 2-random form holds.
- **One lemma that flips it.** The density–majority lemma (cylinders + measure version).
- **Novel vs formalization-only.** Formalization-only. Feasibility medium (Mathlib has
  measure theory; Lebesgue density inventory unchecked).
- **Status: SPEC DONE.**

### H4 — Deutsch fixed point (classical easy, quantum medium)

- **Exact claim.** Classical: every f : Fin N → Fin N has a periodic point
  (∃ x k, 0 < k ∧ f^[k] x = x); equivalently the uniform distribution over the cycle
  is stationary. Quantum: every CPTP map Φ has a fixed density matrix ρ, Φ(ρ) = ρ.
  Full spec in `quantum-ctc/QUANTUM-CTC.md` (T2).
- **What proves it.** Classical: finite pigeonhole on the orbit. Quantum: Brouwer on
  the density-matrix simplex OR a linear-algebra eigenvalue-1 route (K(Φ) has
  eigenvalue 1 with a PSD eigenvector) — scope the linear-algebra route first, it
  dodges Brouwer.
- **One lemma that flips it.** Classical: the finite functional-graph cycle lemma.
  Quantum: Brouwer for the density-matrix simplex (or the eigenvalue-1 lemma).
- **Novel vs formalization-only.** Formalization-only (Deutsch 1991; folklore).
  Brouwer is NOT in Mathlib (verified by grep) but EXISTS in Lean 4 externally
  (Scarf route arXiv:2607.05987; LeanEconomics Thm 17.3) — adaptation, not from-scratch.
- **Status: H4-classical PROVED Dec 8, 2026 — `attack/Cycle.lean`
  (`exists_periodic_point`): exit 0 in 4.8s with minimal imports, axiom audit
  `[propext, Classical.choice, Quot.sound]` only, 0 sorry.** (An earlier full
  `import Mathlib` attempt was killed at ~8.5 min under cell I/O starvation; the
  minimal-import retry is the working pattern for this cell.)

### H5 — P_CTC ⊆ PSPACE (AW Lemma 1, best first CTC theorem)

- **Exact claim.** Every language decided by a deterministic Deutsch-CTC algorithm is
  in PSPACE. Full spec in `quantum-ctc/QUANTUM-CTC.md` (T3). Flipped by the
  cyclic-string lemma (y* = C′^(2^p(n))(y) is cyclic; the forced output bit is the
  same for every cyclic string).
- **Novel vs formalization-only.** Formalization-only. Feasibility medium; needs a
  PSPACE definition — Anthropic's machine model may already supply it (check
  `Challenge/Machine.lean`).
- **Status: SPEC DONE.** Build order: H4-classical → H5 → H2 → BQP ⊆ PSPACE.

### H6 — Oracle-presentation lemma (channel (iii) / 7D boundary)

- **Exact claim.** Define the 7D boundary as an oracle with a read-out — i.e. give the
  precise definition the paper lacks — and then assess deg_T(boundary) ≥ 0′. Without
  this definition, claim (c) ("K computable relative to the boundary") is empty: any
  oracle ≥_T 0′ computes K (K ≡_T 0′), so all content is the undefended assertion
  about the boundary's degree.
- **One lemma that flips it.** The oracle-presentation lemma (boundary as oracle +
  read-out protocol).
- **Novel vs formalization-only.** Definition-first work (Alpöge): the definition IS
  the deliverable. If the definition is built and deg_T(boundary) ≥ 0′ turns out
  provable, that would be novel; as it stands the claim is a triviality wrapped around
  an undefined oracle.
- **Status: SPEC DONE (definition missing — this is the work).**

### H7 — Th(𝕆) language pin + interpretability lemma

- **Exact claim.** In the ring language, Th(𝕆) is decidable — a one-line corollary of
  Tarski RCF decidability/QE + parameter-free interpretability of 𝕆 ≅ ℝ⁸ in ℝ (same
  for J₃(𝕆)). With ℕ added it is FALSE; with exp it is OPEN (Macintyre–Wilkie
  conditional on Schanuel — flagged unverified). The paper never pins the language;
  pinning it IS the target.
- **One lemma that flips it.** The interpretability lemma (𝕆 ≅ ℝ⁸ with
  integer-polynomial multiplication, parameter-free in ℝ).
- **Novel vs formalization-only.** Formalization-only (and trivial as mathematics).
- **Status: SPEC DONE.**

### H8 — 3-body Pour-El–Richards noncomputability (the only genuinely-novel opening)

- **Exact claim (NOT the paper's).** Whether the specific 3-body scattering map in the
  paper exhibits Pour-El–Richards-type noncomputability (noncomputable ODE solutions
  from computable data). The paper never asks this; chaos here is precision growth,
  not uncomputability; cardinality 𝔠 is set theory; the qutrit threshold is Jordan
  algebra. If pursued and proved, it would be a NEW result.
- **Status: FLAGGED ONLY — not the paper's claim; do not present as a rebuttal.**

### H9 — BQP ⊆ PSPACE, AW Thm 4, full AW (BQP_CTC = PSPACE)

- Moonshots, queued behind H2/H5. BQP ⊆ PSPACE = H2's path-sum lemma + space
  accounting. AW Thm 4 needs NC formalized (Cramer's rule over rational functions,
  symbolic limits). Full AW needs H4+H5+H2+BQP⊆PSPACE+fault tolerance. Not first
  targets; a multi-year program.

## Verdicts on the paper's four closures

| # | Channel (paper's order) | Paper's closure | Verdict | Sharpest hole |
|---|------------------------|-----------------|---------|---------------|
| (i) | Closed dynamics / Zeno supertasks | ML bound caps steps in finite time; exceeding the rate → kugelblitz | **GAPPY** | Jordan 2017: steps ≠ orthogonal transitions; cap needs an un-stated information-density premise. Lean proves step-cap arithmetic only. |
| (ii) | Unsteered randomness / majority cylinders | Randomness reduces to Turing-computable majority cylinders; Sacks measure-zero | **GAPPY** | Ω is MLR and ≡_T 0′ (Chaitin 1975) — unqualified "randomness gives no power" is false; only Haar-typicality (2-MLR minimal pair) saves it, and that is assumed. Math is DMSS 1956 (TRUE/TRIVIAL); Lean proves only the >1/2 arithmetic fragment; Sacks (ii)(b) has no Lean counterpart. |
| (iii) | Steered aiming / oracle machines | 7D oracle harvest capped ≤1611 bits/Hubble age; infinitely many provable sentences blinded past every computable schedule | **GAPPY** | "No physical process instantiates a non-computable oracle" is an assumption, not an argument (Beggs et al.: idealized exact-real experiments-as-oracles exceed TM power up to P/poly; turns on open infinite-precision question). Lean theorem is about proof lengths/Kraft weights — caps quantity, not existence. |
| (iv) | Malament–Hogarth | Blueshift → kugelblitz collapse before readout | **REFUTED** (as a general closure mechanism) | Lean assumes β past threshold (pure arithmetic, verified firsthand). Etesi–Németi 2002: finite yes/no signal carries finite energy (Burko–Ori); Kerr inner horizon is a weak singularity (Ori, distortion ≤10⁻⁵⁵); both worldlines geodesics; divergence assumes infinite-duration signalling. Andréka et al. 2011: blueshift-free wormhole-CTC design. PLUS scope vacuity: Thm 11 assumes globally hyperbolic spacetime, in which MH points cannot exist by definition — so the theorem's MH half is vacuous for the interesting case and its mechanism fails for the flagship Kerr design. See `attack/MH-REDUCTION.md`. |

**Headline: none of the four closures holds; one is refuted, three are gappy.**
The paper's Theorem 11 does not close 3+1D hypercomputation as claimed. What the paper
does contain that is real: the algebraic core (cross-product rigidity, Glennie, Tsirelson
— assessed in the parent conversation), one correct restatement of DMSS 1956, one correct
trivial corollary of Tarski, and four arithmetic/combinatorial Lean cores that are real
but do not assemble into the claimed impossibility theorem. The genuinely novel
computability content in the lane is: none (1X3). The genuinely novel opening adjacent
to the lane is H8 (not the paper's claim).
