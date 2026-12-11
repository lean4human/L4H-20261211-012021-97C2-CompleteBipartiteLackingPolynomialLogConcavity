import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ m n : ℕ, 2 ≤ m → 2 ≤ n →
      let Config : Type := (Fin (m - 1) → Fin n) × (Fin n → Fin m)
      let recurrent : Config → Prop := fun c =>
        ∃ orient : Option (Fin (m - 1)) → Fin n → Bool,
          (∀ i : Fin (m - 1),
            ((Finset.univ : Finset (Fin n)).filter
              (fun j => orient (some i) j = true)).card ≤ (c.1 i : ℕ)) ∧
          (∀ j : Fin n,
            ((Finset.univ : Finset (Option (Fin (m - 1)))).filter
              (fun i => orient i j = false)).card ≤ (c.2 j : ℕ))
      let lacking : Config → ℕ := fun c =>
        (Finset.univ : Finset (Fin (m - 1))).sum (fun i => n - (c.1 i : ℕ) - 1) +
          (Finset.univ : Finset (Fin n)).sum (fun j => m - (c.2 j : ℕ) - 1)
      let coeff : ℕ → ℕ := fun k =>
        ((Finset.univ : Finset Config).filter (fun c => recurrent c ∧ lacking c = k)).card
      ∀ k : ℕ, 0 < k → coeff (k - 1) * coeff (k + 1) ≤ coeff k * coeff k
