import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (twisted : Bool) (k : ℕ),
    5 ≤ n → 3 ≤ k → k ≤ 2 * n - 5 →
    let Vertex := Fin n × Bool
    let forwardEdge (u v : Vertex) : Prop :=
      (u.1 = v.1 ∧ u.2 ≠ v.2) ∨
      (u.1.val + 1 = v.1.val ∧ u.2 = v.2) ∨
      (u.1.val + 1 = n ∧ v.1.val = 0 ∧ v.2 = (if twisted then !u.2 else u.2))
    let ladder : SimpleGraph Vertex :=
      { Adj := fun u v => u ≠ v ∧ (forwardEdge u v ∨ forwardEdge v u)
        symm := ⟨by
          intro u v adjacent
          exact ⟨Ne.symm adjacent.1, adjacent.2.elim Or.inr Or.inl⟩⟩
        loopless := ⟨by
          intro u adjacent
          exact adjacent.1 rfl⟩ }
    let Facet := { F : Finset Vertex //
      let remaining := (Finset.univ : Finset Vertex) \ F
      remaining.card = k ∧ ¬ (ladder.induce (↑remaining : Set Vertex)).Connected }
    ∃ (m : ℕ) (order : Fin m ≃ Facet),
      ∀ (i j : Fin m), i < j →
        ∃ l : Fin m, l < j ∧
          (order i).val ∩ (order j).val ⊆ (order l).val ∩ (order j).val ∧
          ((order j).val \ (order l).val).card = 1
