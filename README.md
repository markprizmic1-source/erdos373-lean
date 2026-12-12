# Erdős Problem 373, unconditionally (Lean 4)

This repository proves in Lean 4 that

  n! = a₁! a₂! ⋯ a_k!,  with n − 1 > a₁ ≥ a₂ ≥ ⋯ ≥ a_k ≥ 2,

has only finitely many solutions. This is Erdős Problem 373, in the form of formal-conjectures'
`Erdos373.erdos_373`, which formal-conjectures lists as open:

| Theorem (`Challenge.lean` / `Solution.lean`) | Statement |
|---|---|
| `Erdos373.erdos_373` | the set `Erdos373.S` of nontrivial solutions is finite |

`Erdos373.S` is copied verbatim from [formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
(`FormalConjectures/ErdosProblems/373.lean`). Hickerson's conjecture, that `16! = 14! 5! 2!` is the largest
solution, remains open.

## How the proof is put together

1. **abc ⇒ #373.** `Erdos373Abc.finite_of_abc` proves that `Erdos373.S` is finite, assuming the statement of
   formal-conjectures' `ABC.abc`. This is our earlier package
   [erdos373-abc-lean](https://github.com/markprizmic1-source/erdos373-abc-lean) (commit 7645045). It is
   registered as PALOMAR-2026-12-10-000029 and merged into formal-conjectures as `erdos_373.variants.of_abc`
   (PR #10113). The result was first proved on paper by F. Luca (Math. Proc. Cambridge Philos. Soc. 143 (2007),
   533–542), conditional on abc.
2. **abc.** On 12 December 2026 OpenAI published a Lean proof of the abc conjecture, `OAI.NumberTheory.ABC.abc`,
   in [openai/math](https://github.com/openai/math) (commit `0a7d702`). Its statement is word for word
   formal-conjectures' `ABC.abc`. The 585 modules it depends on are included under `OAI/`
   (Apache-2.0, see `LICENSE-APACHE-OAI`). They need only Mathlib.
3. **Port to Lean v4.36.0.** OpenAI's library pins Lean v4.34.1 and Mathlib `d13f23b7`. Here it is built with Lean and
   Mathlib v4.36.0, the versions of step 1. 36 of the 585 OpenAI files needed changes for the newer Mathlib, all
   listed in `PORTING.patch` (a diff against openai/math 0a7d702). The statement of `OAI.NumberTheory.ABC.abc` is
   unchanged. The changes are to proofs, renamed lemmas and induction-case names (`| h` → `| ind`); four uses of
   `MultilinearMap R` became `MultilinearMap (RingHom.id R)`, the new spelling of the same type.

`Solution.lean` composes steps 1 and 2.

## Build

```
lake exe cache get
lake build
```

Lean `v4.36.0`, Mathlib `v4.36.0`. `#print axioms Erdos373.erdos_373` gives `[propext, Classical.choice, Quot.sound]`.

## Caveats

OpenAI's abc proof is machine-checked by the Lean kernel, but its manuscript has not been refereed and no human
mathematician has reviewed it. The Erdős #373 part was written by an AI agent and checked by the Lean kernel.
There was no line-by-line human review.

## Authorship and licences

Mark Vladimir Prizmic (maintainer); the Lean code in `Erdos373Abc/`, `Solution.lean` and `Challenge.lean` was
written with Claude (Anthropic). Our files: MIT (`LICENSE`). `OAI/`: © OpenAI, Apache-2.0, modified as listed in `PORTING.patch`.

An earlier commit (2b0a261) built the same proof with OpenAI's original pins (Lean v4.34.1) and a backport of the
prime number theorem; it is superseded by this version.
