# H2 — bridge audit and direct circuit reduction

Date: 2026-12-08. Status: SOURCE SAMPLE PASSED; KERNEL AUDIT NOT RUN; NO VENDORING.
Hypercompute baseline: 2e6cb1695c3515419eb3c86162ca5864f1cd0519.
Upstream: https://github.com/anthropics/formal-math/tree/6bb031d7ecd6f25331359cd20e5d4333f389da9b/lattices
License: Apache-2.0, upstream LICENSE and source headers. Preserve both and any applicable NOTICE on redistribution.

## Source audit

Read the implementation files, not only Challenge/Machine.lean (whose proofs are placeholders). Solution/Machine.lean imports CryptoConsistency.

Pinned source:
- [Theorems/Classes.lean](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/lattices/proof/CryptoConsistency/Theorems/Classes.lean), blob dedbedd8a7bf40445792f2d0418da401b0c8f1c6: P_eq uses Set.ext, mem_P_iff_polyTimeStr and polyTimeStr_iff; BQP_eq uses Set.ext and the two mem_BQP_iff results.
- [Theorems/Circuits.lean](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/lattices/proof/CryptoConsistency/Theorems/Circuits.lean), blob 53aa5187cff40c022f01e362d8594c1812bce12e: circuits_simulate_machine calls MachineToCircuit.exists_family and proves the index arithmetic.
- Additional sampled dependencies: Theorems/Functions.lean, BoundedError/BQP.lean, MachineToCircuit/Family.lean; definitions ConsistencyDefs/{Circuits,Classes,Turing}.lean and CryptoDefs/Foundations.lean. No explicit sorry, admit, sorryAx, axiom, unsafe or native_decide tokens in these sampled files. This is a lexical observation, not a transitive or semantic audit.
- No bridge asserts decidability of BQP. The theorem circuits_simulate_machine has the machine-to-circuit direction and does not furnish a classical simulation of arbitrary circuits.

Upstream Lean v4.34.1, Mathlib d13f23b723b8a846827a245b89c10fc7d3f11612. Hypercompute Lean v4.35.0-rc2, Mathlib 0653561. Do not change the existing project pin merely to reuse upstream. No Lean executable or direct GitHub network access was available in the audit environment. Source was read via GitHub API. Neither upstream build nor compatibility build nor axiom audit was performed.

## Reproducible kernel gate (pending)

Run on an isolated disposable runner, no credentials or secrets, with upstream at the exact commit above. Upstream includes native metaprogramming code; inspect the execution surface before building. Do not import Challenge. Run from lattices with its pinned manifest:

```sh
lake exe cache get
lake build CryptoConsistency
cat > BridgeAudit.lean <<'LEAN'
import CryptoConsistency.Theorems.Classes
import CryptoConsistency.Theorems.Circuits
#print axioms Crypto.Complexity.P_eq
#print axioms Crypto.Complexity.BQP_eq
#print axioms Crypto.Complexity.circuits_simulate_machine
LEAN
set -o pipefail
lake env lean BridgeAudit.lean 2>&1 | tee bridge-audit.log
```

Archive build and audit logs, git SHA and lean --version. Require exit zero and all three declarations to report only propext, Classical.choice, Quot.sound (or subsets thereof); any missing output, sorryAx, extra axiom or compile failure fails the gate. Repeat for any imported theorem in the actual H2 dependency closure and on Hypercompute's exact target toolchain. A lexical scan or upstream build alone is insufficient.

## H2: direct route, no machine bridge required

The [circuit definitions](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/lattices/ConsistencyDefs/Circuits.lean) specify a finite list of gates with wire indices, a computable finite description, and TM2.Uniform (a TM prints descBits from unary n in polynomial time). [Gate.mat](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/lattices/CryptoDefs/Foundations.lean) uses X, H, S, T, CNOT, Toffoli, all with entries in Q(sqrt(2),i).

Stronger written target: if a total computable generator outputs finite valid circuits (no polynomial bound required) and each input has acceptance probability either >= 2/3 or <= 1/3 according to membership, then the language has a total recursive characteristic function. Corollary: no such family decides a fixed effective encoding of HALT. The uniformity hypothesis is essential; an arbitrary family may encode an undecidable unary language in its choice of output gate by length. No claim about unrestricted real-valued gates.

Represent amplitudes by rational quadruples a+b sqrt(2)+i(c+d sqrt(2)). Addition, multiplication and conjugation are rational operations using sqrt(2)^2=2, i^2=-1. Every matrix placement, matrix product and basis-state amplitude is a finite computation in that ring; the gate constants have explicit rational quadruples. Sum conjugate products over the accepting basis states to obtain A+B sqrt(2) with A,B rational. Decide the sign of A-1/2+B sqrt(2) by rational signs and, when signs oppose, compare (A-1/2)^2 with 2 B^2 (reverse the result as appropriate for the signs). This is exact; no equality oracle on arbitrary real numbers is needed. The gap makes the threshold decision correct. Generator termination plus finite simulation plus exact sign decides membership. This is a written proof, not Lean-certified.

Missing certification lemmas, in order of dependency:
1. Finite circuit syntax with effective encoding/decoding; prove the decoder computes the semantics of the generator's descriptions.
2. Computable rational-quadruple operations and interpretation homomorphism to complex numbers; exact sign for the real subring.
3. Gate placement and finite circuit evaluation commute with interpretation; accepting probability is represented by an exact real-subring pair.
4. Total recursive simulator/threshold composition in Mathlib's computability model; require computational realizability, not merely a classical Decidable instance.
5. Pin an effective binary encoding of the HALT diagonal problem and apply the corresponding Mathlib undecidability theorem.

This is a reduction of H2 to smaller arithmetic and computability obligations, not certification of H2. Polynomial-time BQP is a corollary of the stronger target; no complexity bound for this simulator is claimed. Compare minimal standalone gate syntax against reusing the upstream definitions only. Do not vendor the bridge tree merely because it exists; H5 may warrant a separate reuse decision.

## Status

Source sample positive; full bridge kernel audit pending. No external files imported. No changes to existing Lean modules, toolchain or CI. H2 remains open as a Lean formalization, not a new mathematical theorem.
