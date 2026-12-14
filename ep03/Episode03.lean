/-
Computer Lens · Lean 4 Tutorial: From Zero to Formal Proofs
Episode 03 — First Code, First Proof Goals

Core Lean 4 only: no imports, no Mathlib. Tested with Lean 4.36.0.

Open this file in VS Code (Lean 4 extension) and move the cursor through it.
The Infoview shows each result, each type and, inside a proof, the goals.
Each "Try" comment describes a deliberate mistake you can make yourself;
the file as shipped compiles without errors.
-/

/-! ## 1. Evaluating expressions -/

#eval 2 + 3                  -- 5
#eval 6 * 7                  -- 42
#eval "Hello" ++ " Lean"   -- "Hello Lean"
#eval true && false          -- false

/-! ## 2. Every expression has a type -/

#check 42                    -- 42 : Nat
#check "Lean"                -- "Lean" : String
#check true && false         -- true && false : Bool
#check 2 + 3                 -- 2 + 3 : Nat
-- Note: `#check true` on its own prints `Bool.true : Bool`.

/-! ## 3. Our first function -/

def double (n : Nat) : Nat := n + n

#eval double 5               -- 10
#check (double)              -- double : Nat → Nat
-- Without the parentheses, `#check double` prints the signature
-- `double (n : Nat) : Nat` instead.

/-! ## 4. The subtraction puzzle -/

#eval 5 - 7                  -- 0    Nat has no negative numbers,
#check 5 - 7                 -- 5 - 7 : Nat   so subtraction stops at 0
#eval (5 : Int) - 7          -- -2

/-! ## 5. Statements have a type too: Prop -/

#check 2 + 2 = 4             -- 2 + 2 = 4 : Prop
#check 2 + 2 = 5             -- 2 + 2 = 5 : Prop
-- `#check` only asks "is this a well-formed statement?", not "is it true?".

/-! ## 6. The Episode 02 proof, without a name

`example` is a theorem without a name. `by` starts a tactic proof.
Cursor at the start of `decide`: one goal, `⊢ 2 + 2 = 4`.
Cursor at the end of `decide`: no goals. -/

example : 2 + 2 = 4 := by
  decide
-- Try: change 4 to 5. Lean reports:
--   Tactic `decide` proved that the proposition
--     2 + 2 = 5
--   is false

/-! ## 7. Hypotheses, a goal that splits, and goals that close

Put the cursor at the start of each tactic line to see the state *before*
that tactic, and at the end of the line to see the state *after* it.
`→` is typed `\to`, `∧` is typed `\and`. -/

example (p q : Prop) : p → q → p ∧ q := by
  intro hp       -- now hp : p is a hypothesis;     goal: q → p ∧ q
  intro hq       -- now hq : q is a hypothesis;     goal: p ∧ q
  constructor    -- 2 goals: `case left` ⊢ p and `case right` ⊢ q
  exact hp       -- closes `left`; only `right` ⊢ q remains
  exact hq       -- closes `right`; no goals
-- Try: change the last line to `exact hp`. Lean reports:
--   Type mismatch
--     hp
--   has type
--     p
--   but is expected to have type
--     q

/-! ## 8. Proving facts about our own function -/

-- A fact about one input: `decide` computes the answer.
theorem double_two : double 2 = 4 := by
  decide

-- A fact about every natural number n: `rfl` works because, once Lean
-- unfolds the definition of `double`, both sides are literally the same.
theorem double_eq (n : Nat) : double n = n + n := by
  rfl
-- Try `decide` here instead. Lean reports:
--   Expected type must not contain free variables
-- `decide` needs a concrete yes-or-no question; n is a variable.
