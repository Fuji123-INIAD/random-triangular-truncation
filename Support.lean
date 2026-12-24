import Std
variable {α : Type}
def cut (R : α → Prop) (j h : α) := R h ∧ h ≠ j

theorem regroup (i j : α) (ne : i ≠ j) (D E : α → Prop)
    (dj : ¬D j) (ei : ¬E i) :
    (∀ h, h ≠ i → h ≠ j → (D h ↔ E h)) ↔
    (∃ R, cut R j = D ∧ cut R i = E ∧
      ∀ S, cut S j = D → cut S i = E → S = R) := by
  constructor
  · intro a
    refine ⟨fun h => D h ∨ E h, ?_, ?_, ?_⟩
    · funext h
      apply propext
      specialize a h
      unfold cut
      by_cases hi : h = i <;> by_cases hj : h = j <;> simp_all [or_iff_right_of_imp]
    · funext h
      apply propext
      specialize a h
      unfold cut
      by_cases hi : h = i <;> by_cases hj : h = j <;> simp_all [or_iff_right_of_imp]
    · intro S d e
      subst D E
      funext h
      apply propext
      unfold cut
      by_cases hi : h = i <;> by_cases hj : h = j <;> simp_all [or_iff_right_of_imp]
  · rintro ⟨R, rfl, rfl, _⟩ h hi hj
    simp [cut, hi, hj]

theorem once (j : α) (R S : α → Prop) (same : R j ↔ S j)
    (eq : cut R j = cut S j) : R = S := by
  funext h
  have e := congrFun eq h
  unfold cut at e
  apply propext
  by_cases hj : h = j <;> simp_all

#print axioms regroup
#print axioms once
