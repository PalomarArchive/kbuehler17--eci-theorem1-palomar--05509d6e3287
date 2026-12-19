module

public import ECI.ThmA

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
attribute [-instance] ECI.decMemAlternating

namespace ECIRegistration

/-- For `n ≥ 3` not a power of two, an even-cycle-intersecting family has at most
`2^(n-2)` members, and at most `2^(n-3)` members of each parity. -/
theorem theorem1 (n : ℕ) (h3 : 3 ≤ n) (hn : ∀ k : ℕ, n ≠ 2 ^ k)
    (F : Finset (Perm (Fin n)))
    (hF : ∀ a ∈ F, ∀ b ∈ F, a ≠ b → ∃ x, Even (minimalPeriod (⇑(a⁻¹ * b)) x)) :
    F.card ≤ 2 ^ (n - 2) ∧
      (F.filter (· ∈ alternatingGroup (Fin n))).card ≤ 2 ^ (n - 3) ∧
      (F.filter (· ∉ alternatingGroup (Fin n))).card ≤ 2 ^ (n - 3) := by
  have core := ECI.thmA n h3 hn F hF
  have agree (P : Perm (Fin n) → Prop) (d₁ d₂ : DecidablePred P) :
      @Finset.filter _ P d₁ F = @Finset.filter _ P d₂ F := by
    ext x
    exact (@Finset.mem_filter _ P d₁ F x).trans (@Finset.mem_filter _ P d₂ F x).symm
  refine ⟨core.1, ?_, ?_⟩
  · rw [← agree _ (fun x => ECI.decMemAlternating x) _]
    exact core.2.1
  · rw [← agree _ (fun x => @instDecidableNot _ (ECI.decMemAlternating x)) _]
    exact core.2.2

end ECIRegistration
