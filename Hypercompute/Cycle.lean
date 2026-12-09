import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Logic.Function.Iterate

/-- **T2-classical — finite functional-graph cycle lemma.**
    Every self-map of a nonempty finite type has a periodic point.
    This is the classical warm-up of the Deutsch fixed-point target (T2):
    the finite-graph cycle whose uniform distribution is stationary, and the
    cheapest lemma that unlocks the CTC definitions (AW's own proof is ~10 lines).
    Status: PROVED Dec 8, 2026 — elaborates exit 0 in 4.8s with minimal imports
    (`Mathlib.Data.Fintype.Pigeonhole`, `Mathlib.Logic.Function.Iterate`); axiom audit
    `[propext, Classical.choice, Quot.sound]` only, 0 sorry. (An earlier full
    `import Mathlib` attempt was killed at ~8.5 min under cell I/O starvation.) -/

theorem exists_periodic_point {N : ℕ} (f : Fin N → Fin N) (x₀ : Fin N) :
    ∃ x : Fin N, ∃ k : ℕ, 0 < k ∧ f^[k] x = x := by
  obtain ⟨i, j, hij, h⟩ := Finite.exists_ne_map_eq_of_infinite (fun n => f^[n] x₀)
  rcases lt_or_gt_of_ne hij with hlt | hgt
  · refine ⟨f^[i] x₀, j - i, by omega, ?_⟩
    have hstep : f^[j - i] (f^[i] x₀) = f^[j] x₀ := by
      rw [← Function.iterate_add_apply]
      congr 1
      omega
    rw [hstep, h]
  · refine ⟨f^[j] x₀, i - j, by omega, ?_⟩
    have hstep : f^[i - j] (f^[j] x₀) = f^[i] x₀ := by
      rw [← Function.iterate_add_apply]
      congr 1
      omega
    rw [hstep, h]

#print axioms exists_periodic_point
