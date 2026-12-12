import Mathlib

def wishpool_target_prop : Prop := (
∀ (n : ℕ) (G : SimpleGraph (Fin n)),
  let veDominating (D : Finset (Fin n)) : Prop :=
    ∀ u v : Fin n, G.Adj u v →
      ∃ d ∈ D, (d = u ∨ G.Adj u d) ∨ (d = v ∨ G.Adj v d)
  let minimalIndependentVE (D : Finset (Fin n)) : Prop :=
    G.IsIndepSet (D : Set (Fin n)) ∧ veDominating D ∧
      ∀ E : Finset (Fin n), E ⊆ D → veDominating E → E = D
  let wellVECovered : Prop :=
    ∀ D E : Finset (Fin n), minimalIndependentVE D → minimalIndependentVE E → D.card = E.card
  let minimumDegreeAtLeastThree : Prop :=
    ∀ v : Fin n, ∃ x y z : Fin n,
      G.Adj v x ∧ G.Adj v y ∧ G.Adj v z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z
  let hasCycleOfLength (k : ℕ) : Prop :=
    ∃ v : Fin n, ∃ c : G.Walk v v, c.IsCycle ∧ c.length = k
  ¬ (G.Connected ∧ wellVECovered ∧ minimumDegreeAtLeastThree ∧
    hasCycleOfLength 7 ∧ ∀ k : ℕ, k < 7 → ¬ hasCycleOfLength k)

)
