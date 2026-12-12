module

public import OAI.NumberTheory.ABC.Main
public import Erdos373Abc

/-!
# Proof of the statement in `Challenge.lean`

`Erdos373Abc.finite_of_abc` proves the finiteness of `Erdos373.S` from the statement of
formal-conjectures' `ABC.abc` (Palomar PALOMAR-2026-12-10-000029). OpenAI's Lean library proves that
statement, word for word, as `OAI.NumberTheory.ABC.abc` (github.com/openai/math, commit
0a7d702ba75db81ba09de7600adeefcd637588c1, files under `OAI/`).
-/

@[expose] public section

open scoped Nat

namespace Erdos373

theorem erdos_373 : S.Finite :=
  Erdos373Abc.finite_of_abc fun ε hε => OAI.NumberTheory.ABC.abc ε hε

end Erdos373

