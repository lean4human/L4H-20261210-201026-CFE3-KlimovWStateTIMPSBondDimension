import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Fintype.Pi
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Complex.Basic

/-- The site-independent periodic trace formula for the normalized W-state (Eq. (8)). -/
def klimovWStateTIMPS (n d : ℕ) (A : Fin 2 → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∀ w : Fin n → Fin 2, Matrix.trace (List.ofFn fun i => A (w i)).prod =
    if ∑ i, (w i : ℕ) = 1 then ((1 / Real.sqrt n : ℝ) : ℂ) else 0

/-- The universal minimum-bond-dimension equality in Problem 4 of arXiv:2306.16456v2. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n →
    (∃ A : Fin 2 → Matrix (Fin (n / 2 + 1)) (Fin (n / 2 + 1)) ℂ,
      klimovWStateTIMPS n (n / 2 + 1) A) ∧
    (∀ (d : ℕ) (A : Fin 2 → Matrix (Fin d) (Fin d) ℂ),
      klimovWStateTIMPS n d A → n / 2 + 1 ≤ d)
