module

public import Mathlib

/-!
# Erdős Problem 373

Erdős Problem 373 asks to show that `n! = a₁! a₂! ⋯ a_k!` with `n - 1 > a₁ ≥ a₂ ≥ ⋯ ≥ a_k ≥ 2` has
only finitely many solutions. Known solutions include `9! = 7! 3! 3! 2!`, `10! = 7! 6! = 7! 5! 3!`
and `16! = 14! 5! 2!`.

The statement and the set `Erdos373.S` are copied verbatim from formal-conjectures
(`FormalConjectures/ErdosProblems/373.lean`, theorem `Erdos373.erdos_373`, category research open).
-/

@[expose] public section

open scoped Nat

namespace Erdos373

/--
Let `S` be the set of non-trivial solutions to the equation `n! = a₁! ··· aₖ!`
such that `a₁ ≥ ... ≥ aₖ` and `n-1 > a₁`.
-/
abbrev S : Set (ℕ × List ℕ) :=
  {(n, l) | n ! = (l.map Nat.factorial).prod ∧ l.Pairwise (· ≥ ·)
    ∧ l.headI < (n - 1 : ℕ) ∧ ∀ a ∈ l, 1 < a }

/-- **Erdős Problem 373.** `n! = a₁! ⋯ a_k!` with `n - 1 > a₁ ≥ ⋯ ≥ a_k ≥ 2` has only finitely many
solutions. -/
theorem erdos_373 : S.Finite := by
  sorry

end Erdos373
