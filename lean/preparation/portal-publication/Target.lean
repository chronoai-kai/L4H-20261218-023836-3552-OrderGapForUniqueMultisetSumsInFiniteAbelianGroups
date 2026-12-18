import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 3 ≤ n →
    ∀ (G : Type) [AddCommGroup G] [Finite G] (g : Fin n → G),
      ¬ Nonempty (G ≃+ (Fin (n - 1) → ZMod 2)) →
      (∀ k : Fin n → ℕ,
        (∑ i : Fin n, k i) = n →
        (∑ i : Fin n, k i • g i) = (∑ i : Fin n, g i) →
        k = (fun _ => 1)) →
      3 * 2 ^ (n - 2) ≤ Nat.card G
