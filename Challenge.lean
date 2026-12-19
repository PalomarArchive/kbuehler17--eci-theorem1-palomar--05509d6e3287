module

public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.SpecificGroups.Alternating

@[expose] public section

/-!
# Even-cycle-intersecting families of permutations, Theorem 1

For a family of permutations of `Fin n`, require the quotient of each distinct pair
of members to have a cycle of even length. A point with even least period gives
such a cycle. This states the total and both parity bounds of Buehler's Theorem 1.
-/

open Equiv Function Finset
noncomputable section

open scoped Classical

namespace ECIRegistration

/-- For `n ≥ 3` not a power of two, an even-cycle-intersecting family has at most
`2^(n-2)` members, and at most `2^(n-3)` members of each parity. -/
theorem theorem1 (n : ℕ) (h3 : 3 ≤ n) (hn : ∀ k : ℕ, n ≠ 2 ^ k)
    (F : Finset (Perm (Fin n)))
    (hF : ∀ a ∈ F, ∀ b ∈ F, a ≠ b → ∃ x, Even (minimalPeriod (⇑(a⁻¹ * b)) x)) :
    F.card ≤ 2 ^ (n - 2) ∧
      (F.filter (· ∈ alternatingGroup (Fin n))).card ≤ 2 ^ (n - 3) ∧
      (F.filter (· ∉ alternatingGroup (Fin n))).card ≤ 2 ^ (n - 3) := by
  sorry

end ECIRegistration
