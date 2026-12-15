import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic

/-! H2: exact comparison in the real quadratic subfield of the six-gate
circuit amplitude ring. This is an arithmetic dependency, not Q-HALT. -/

namespace Hypercompute

/-- An executable rational-only sign test for a + b √2. -/
def quadraticPositive (a b : ℚ) : Bool :=
  if 0 ≤ a then
    if 0 ≤ b then decide (0 < a ∨ 0 < b)
    else decide (2 * b ^ 2 < a ^ 2)
  else
    if 0 ≤ b then decide (a ^ 2 < 2 * b ^ 2)
    else false

private theorem real_quadratic_square (b : ℝ) :
    (b * Real.sqrt 2) ^ 2 = 2 * b ^ 2 := by
  calc
    (b * Real.sqrt 2) ^ 2 = b ^ 2 * (Real.sqrt 2) ^ 2 := by ring
    _ = 2 * b ^ 2 := by rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]; ring

/-- The rational comparison returns true exactly for a positive real
interpretation. No real-valued comparison occurs in the algorithm. -/
theorem quadraticPositive_correct (a b : ℚ) :
    quadraticPositive a b = true ↔ 0 < (a : ℝ) + (b : ℝ) * Real.sqrt 2 := by
  have hs : 0 < Real.sqrt 2 := Real.sqrt_pos.2 (by norm_num)
  have hsq := real_quadratic_square (b : ℝ)
  by_cases ha : 0 ≤ a
  · have haR : (0 : ℝ) ≤ (a : ℝ) := by exact_mod_cast ha
    by_cases hb : 0 ≤ b
    · have hbR : (0 : ℝ) ≤ (b : ℝ) := by exact_mod_cast hb
      simp only [quadraticPositive, if_pos ha, if_pos hb, decide_eq_true_eq]
      have hc : (0 < a ∨ 0 < b) ↔ ((0 : ℝ) < (a : ℝ) ∨ (0 : ℝ) < (b : ℝ)) := by
        constructor
        · rintro (h | h)
          · exact Or.inl (by exact_mod_cast h)
          · exact Or.inr (by exact_mod_cast h)
        · rintro (h | h)
          · exact Or.inl (by exact_mod_cast h)
          · exact Or.inr (by exact_mod_cast h)
      rw [hc]
      constructor
      · rintro (h | h)
        · exact add_pos_of_pos_of_nonneg h (mul_nonneg hbR hs.le)
        · exact add_pos_of_nonneg_of_pos haR (mul_pos h hs)
      · intro h
        by_contra! hn
        have hm := mul_nonpos_of_nonpos_of_nonneg hn.2 hs.le
        linarith [hn.1]
    · have hbR : (b : ℝ) < 0 := by exact_mod_cast (lt_of_not_ge hb)
      have hneg : 0 ≤ -((b : ℝ) * Real.sqrt 2) :=
        neg_nonneg.mpr (mul_nonpos_of_nonpos_of_nonneg hbR.le hs.le)
      have hn : (-((b : ℝ) * Real.sqrt 2)) ^ 2 = 2 * (b : ℝ) ^ 2 := by
        calc
          (-((b : ℝ) * Real.sqrt 2)) ^ 2 = ((b : ℝ) * Real.sqrt 2) ^ 2 := by ring
          _ = 2 * (b : ℝ) ^ 2 := hsq
      simp only [quadraticPositive, if_pos ha, if_neg hb, decide_eq_true_eq]
      have hc : (2 * b ^ 2 < a ^ 2) ↔ (2 * (b : ℝ) ^ 2 < (a : ℝ) ^ 2) := by
        constructor <;> intro h <;> exact_mod_cast h
      rw [hc, ← hn, sq_lt_sq₀ hneg haR]
      constructor <;> intro h <;> linarith
  · have haR : (a : ℝ) < 0 := by exact_mod_cast (lt_of_not_ge ha)
    by_cases hb : 0 ≤ b
    · have hbR : (0 : ℝ) ≤ (b : ℝ) := by exact_mod_cast hb
      have hneg : 0 ≤ -(a : ℝ) := neg_nonneg.mpr haR.le
      have hmul : 0 ≤ (b : ℝ) * Real.sqrt 2 := mul_nonneg hbR hs.le
      have hn : (-(a : ℝ)) ^ 2 = (a : ℝ) ^ 2 := by ring
      simp only [quadraticPositive, if_neg ha, if_pos hb, decide_eq_true_eq]
      have hc : (a ^ 2 < 2 * b ^ 2) ↔ ((a : ℝ) ^ 2 < 2 * (b : ℝ) ^ 2) := by
        constructor <;> intro h <;> exact_mod_cast h
      rw [hc, ← hn, ← hsq, sq_lt_sq₀ hneg hmul]
      constructor <;> intro h <;> linarith
    · have hbR : (b : ℝ) < 0 := by exact_mod_cast (lt_of_not_ge hb)
      have hnon : (a : ℝ) + (b : ℝ) * Real.sqrt 2 ≤ 0 :=
        add_nonpos haR.le (mul_nonpos_of_nonpos_of_nonneg hbR.le hs.le)
      simp [quadraticPositive, ha, hb, not_lt_of_ge hnon]

/-- Exact threshold comparison for a probability represented by a quadratic pair. -/
def quadraticAccept (a b : ℚ) : Bool := quadraticPositive (a - 1 / 2) b

theorem quadraticAccept_correct (a b : ℚ) :
    quadraticAccept a b = true ↔ (1 / 2 : ℝ) < (a : ℝ) + (b : ℝ) * Real.sqrt 2 := by
  rw [quadraticAccept, quadraticPositive_correct]
  push_cast
  constructor <;> intro h <;> linarith

-- Executable examples exercising every sign branch and the zero boundary.
example : quadraticPositive 0 0 = false := by decide +kernel
example : quadraticPositive 0 1 = true := by decide +kernel
example : quadraticPositive 2 (-1) = true := by decide +kernel
example : quadraticPositive 1 (-1) = false := by decide +kernel
example : quadraticPositive (-1) 1 = true := by decide +kernel
example : quadraticPositive (-2) 1 = false := by decide +kernel
example : quadraticPositive (-1) (-1) = false := by decide +kernel
example : quadraticAccept (1 / 2) 0 = false := by decide +kernel

end Hypercompute

#print axioms Hypercompute.quadraticPositive_correct
#print axioms Hypercompute.quadraticAccept_correct
