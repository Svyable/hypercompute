# Anthropic formal-math/lattices — machine-model check (coordinator, Dec 8, 2026)

Read-only text fetch via `gh api` (no clone, no build, no run). Reference copies:
`Machine-lean-reference.txt` (Challenge/Machine.lean, 357 lines) and
`Solution-Machine-lean-reference.txt` (Solution/Machine.lean, 9 lines).

## What is verified firsthand

- Repo `anthropics/formal-math`, folder `lattices/`, published Nov 30, 2026, Apache 2.0,
  research artifact (not maintained, no contributions). README claims: 132 main + 190
  intermediate statements, 63 machine-model theorems, Comparator-checked, 3 standard
  axioms; build ~1h / 12 cores / 12 GB RAM / 21 GB disk; CI runs only when started by
  hand; `lattices/` not yet Palomar-submitted.
- **Definitions exist.** `CryptoDefs/` (quantum word-RAM machine, ~1,000 lines) and
  `ConsistencyDefs/` (Turing machines, circuits, classes) are definition-only imports
  of `Challenge/Machine.lean`. The file references `Machine.P`, `Machine.BPP`,
  `Machine.PSPACE`, `Machine.BQP`, `TM2.P/BPP/PSPACE/BQP`, `TM2.Uniform`, `QCirc`,
  `circuits_simulate_machine`, `turing_simulates_machine` — so the machine model,
  the four classes, uniform circuit families, and the simulation statements all exist
  as Lean definitions/theorem statements.
- **The 63 bridge theorems exist as sorry'd challenge statements.** `Challenge/Machine.lean`
  states all 63 with `by sorry` (verified: every theorem in the file ends in sorry,
  including `P_eq`, `BPP_eq`, `PSPACE_eq`, `BQP_eq`, `machine_eq_standard`,
  `circuits_simulate_machine`, `turing_simulates_machine`).
- **Proofs are claimed to live in `proof/CryptoConsistency/`.** `Solution/Machine.lean`
  (9 lines) just imports `CryptoConsistency`; `comparator-machine.json` maps
  `Challenge.Machine` → `Solution.Machine` with all 63 theorem names. The proof tree
  is deep and topical: `MachineToTuring/` (Programs, Stacks), `CircuitToMachine/`
  (Describer, Gates, Program, Reader), `TuringToMachine/`, `BoundedError/`, `Coins/`,
  `Deterministic/`, `Hosting/`, `Languages/`, `MachineToCircuit/`, `Models/`, `Oracle/`,
  `Resources/`, `Simulation/`, `Strings/`, `Theorems/` (Circuits, Classes, Functions,
  Oracles, Resources), `UniformFamilies.lean`.

## What is NOT verified firsthand

- Whether each of the 63 bridge theorems is actually proved sorry-free in
  `proof/CryptoConsistency/`. No proof file was read for sorry-freedom and nothing was
  elaborated (per hard limits: no building/running external code). The repo README
  claims Comparator-checked; that claim is NOT independently verified here.
- Whether the word-RAM model supports a halting/uniformity statement in the form Q-HALT
  needs, or whether a circuit↔word-RAM simulation is among the proved bridges
  (`circuits_simulate_machine` is stated; its proof status is unverified).

## Consequence for H2 (Q-HALT)

- The DEFINITIONAL bulk exists and is reusable (Apache 2.0): word-RAM machine, classes,
  uniformity, circuits. Restating Q-HALT in the word-RAM model is the concrete next step.
- The BRIDGE proofs (P_eq, BQP_eq, simulations) are claimed-proved, not verified-proved.
  Before building on them, verify a sample firsthand (read `proof/CryptoConsistency/`
  for sorry-freedom on `P_eq`, `BQP_eq`, `circuits_simulate_machine`,
  `turing_simulates_machine`) — that is H2's immediate next check, and it needs
  Sven's go-ahead only if it involves running/building their code (reading text is fine).
- If the bridges check out, H2's cost collapses to: restate Q-HALT in the word-RAM model
  + the path-sum simulation lemma + Mathlib halting undecidability. If they do not,
  H2 is back to medium-hard (prove the bridges ourselves or define our own model).
