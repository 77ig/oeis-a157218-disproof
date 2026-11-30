module

public import Init

/-!
# Disproof of Zhi-Wei Sun's OEIS A157218 Conjecture

Zhi-Wei Sun conjectured (OEIS A157218) that every odd integer `N > 34` can be
expressed in the form `p + 2 ^ x + 7 * 2 ^ y` where `p` is a prime satisfying
`p % 6 = 1` and `x ≥ 1`, `y ≥ 1`.

This module states the explicit counterexample `N = 445466268731` (crediting the
November 25, 2026 X witness).
-/

namespace OEISA157218

/-- Standard primality predicate on natural numbers: `p ≥ 2` and every
factorization `a * b = p` is trivial. -/
@[expose] public def IsPrime (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ a b : Nat, a * b = p → a = 1 ∨ b = 1

/-- Explicit disproof of Zhi-Wei Sun's OEIS A157218 conjecture via the odd
counterexample `N = 445466268731 > 34` (Nov 25, 2026 X witness). -/
public theorem disproof :
    ¬ ∃ p x y : Nat,
      IsPrime p ∧ p % 6 = 1 ∧ 1 ≤ x ∧ 1 ≤ y ∧
      p + 2 ^ x + 7 * 2 ^ y = 445466268731 := by
  sorry

end OEISA157218
