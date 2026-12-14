# Lean 4 Tutorial — Episode 03: Your First Code and Proof Goals

Companion code for **Episode 03** of *Lean 4 Tutorial: From Zero to Formal Proofs* on **Computer Lens**.

**Watch:** https://youtu.be/bUhKtkfngQg

Core Lean 4 only: no Mathlib, no imports. Tested with **Lean 4.36.0**.

## Files

| File | What it shows |
|---|---|
| `Episode03.lean` | The full episode, annotated: `#eval`, `#check`, a first function, Nat vs Int subtraction, `Prop`, and proofs with `decide`, `intro`, `constructor`, `exact` and `rfl`. "Try" comments describe mistakes to make on purpose and the errors Lean gives. |
| `Short01.lean` | Why `5 - 7` is `0` for natural numbers, plus a one-line proof that `5 - 7 + 7 = 7`. |
| `Short02.lean` | A proof that `2 + 2 = 4`. Change 4 to 5 and watch `decide` refuse; replace `decide` with `sorry` and see the warning. |
| `Short03.lean` | A goal `p ∧ q` splitting into 2 goals and closing one by one. Change the last `exact hq` to `exact hp` and Lean refuses. |

## Run it

**In VS Code (recommended).** Install the *Lean 4* extension (`leanprover.lean4`), open a Lean project folder (for example one made with `lake new`), put the files in it and open one. Move the cursor through the file and watch the **Infoview**:

- on an `#eval` or `#check` line: its result or type;
- at the start of a tactic line: the goals *before* that tactic;
- at the end of a tactic line: the goals *after* it (`No goals` means the proof is complete).

**From a terminal**, inside a Lake project:

```bash
lake env lean Episode03.lean
lake env lean Short01.lean
```

Each `#eval` and `#check` prints a line. Proofs print nothing when Lean accepts them. `Short01.lean` prints `0`, `7`, `-2`.

Without a project, `lean Episode03.lean` works too, since nothing is imported.

## Typing the symbols

In VS Code with the Lean extension: `\to` → `→`, `\and` → `∧`. The abbreviation converts once it is complete, or when you press Space or Tab.
