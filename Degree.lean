import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.NormedSpace.OperatorNorm.Basic
import Mathlib.Tactic.Linarith

open Finset Function

theorem centered {I K : Type} [Fintype I] [DecidableEq I]
    [Fintype K] [Nonempty K]
    (h : I) (f g : (I → K) → ℂ)
    (hf : ∀ x, ∑ a : K, f (update x h a) = 0)
    (hg : ∀ x a, g (update x h a) = g x) :
    ∑ x, f x * g x = 0 := by
  let t : ((I → K) × K) → ((I → K) × K) :=
    fun p => (update p.1 h p.2, p.1 h)
  have inv : Involutive t := by
    rintro ⟨x,a⟩
    simp [t, update_idem]
  have e := Equiv.sum_comp (inv.toPerm t)
    (fun p => f p.1 * g p.1)
  rw [← univ_product_univ, sum_product, sum_product] at e
  change (∑ x, ∑ a : K, f (update x h a) * g (update x h a)) =
    ∑ x, ∑ _ : K, f x * g x at e
  simp only [hg, ← sum_mul, hf, zero_mul, sum_const_zero,
    sum_const, card_univ, nsmul_eq_mul, mul_assoc, ← mul_sum] at e
  exact (mul_eq_zero.mp e.symm).resolve_left
    (Nat.cast_ne_zero.mpr (Fintype.card_ne_zero (α := K)))

open scoped ComplexConjugate

theorem energy {I K : Type} [Fintype I] [DecidableEq I]
    [Fintype K] [Nonempty K]
    (A : Finset I) (F : Finset I → (I → K) → ℂ)
    (zero : ∀ D ∈ A.powerset, ∀ h ∈ D,
      ∀ x, ∑ a : K, F D (update x h a) = 0)
    (free : ∀ D ∈ A.powerset, ∀ h ∈ A, h ∉ D →
      ∀ x a, F D (update x h a) = F D x) :
    (∑ x, (∑ D ∈ A.powerset, F D x) *
      conj (∑ D ∈ A.powerset, F D x)) =
    ∑ D ∈ A.powerset, ∑ x, F D x * conj (F D x) := by
  have off (D E : Finset I) (hd : D ∈ A.powerset)
      (he : E ∈ A.powerset) (ne : E ≠ D) :
      ∑ x, F D x * conj (F E x) = 0 := by
    by_cases h : D ⊆ E
    · obtain ⟨j,hj,hj'⟩ :=
        not_subset.mp (fun e => ne (Subset.antisymm e h))
      simp_rw [mul_comm (F D _)]
      apply centered j (fun x => conj (F E x)) (F D)
      · intro x
        rw [← map_sum, zero E he j hj, map_zero]
      · exact free D hd j (mem_powerset.mp he hj) hj'
    · obtain ⟨j,hj,hj'⟩ := not_subset.mp h
      apply centered j (F D) (fun x => conj (F E x))
        (zero D hd j hj)
      intro x a
      rw [free E he j (mem_powerset.mp hd hj) hj']
  simp only [map_sum, sum_mul, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun D hd => ?_
  rw [sum_comm,
    sum_eq_single_of_mem D hd (fun E he ne => off E D he hd ne.symm)]

noncomputable section
variable {I K : Type} [Fintype I] [DecidableEq I]
  [Fintype K] [DecidableEq K]

def ker (D : Finset I) (x y : I → K) : ℂ :=
  ∏ i ∈ D, ((if x i = y i then (Fintype.card K : ℂ) else 0) - 1)

def piece (f : (I → K) → ℂ) (D : Finset I) (x : I → K) : ℂ :=
  ∑ y, ker D x y * f y

theorem expand (f : (I → K) → ℂ) (x : I → K) :
    (∑ D ∈ (univ : Finset I).powerset, piece f D x) =
    (Fintype.card K : ℂ)^Fintype.card I * f x := by
  unfold piece ker
  rw [sum_comm]
  simp only [← sum_mul, ← prod_add_one, sub_add_cancel]
  rw [sum_eq_single_of_mem x (mem_univ _)]
  · simp
  · intro y _ ne
    obtain ⟨i,hi⟩ := Function.ne_iff.mp ne
    rw [prod_eq_zero (mem_univ i) (if_neg (Ne.symm hi)), zero_mul]

omit [Fintype I] in
theorem ker_free (D : Finset I) (h : I) (hn : h ∉ D)
    (x y : I → K) (a : K) :
    ker D (update x h a) y = ker D x y := by
  refine prod_congr rfl fun i hi => ?_
  rw [update_of_ne (show i ≠ h from fun e => hn (e ▸ hi))]

omit [Fintype I] in
theorem ker_zero (D : Finset I) (h : I) (hm : h ∈ D)
    (x y : I → K) :
    ∑ a : K, ker D (update x h a) y = 0 := by
  have eq (a : K) : ker D (update x h a) y =
      ((if a = y h then (Fintype.card K : ℂ) else 0) - 1) *
        ker (D.erase h) x y := by
    rw [← ker_free (D.erase h) h (by simp) x y a]
    unfold ker
    rw [← mul_prod_erase D _ hm, update_self]
  simp [eq, ← sum_mul, sum_sub_distrib]

theorem piece_small [Nonempty K] (f : (I → K) → ℂ)
    (D : Finset I) (h : I) (hm : h ∈ D)
    (free : ∀ y a, f (update y h a) = f y) (x : I → K) :
    piece f D x = 0 := by
  apply centered h (ker D x) f _ free
  intro y
  have sym (w : I → K) : ker D x w = ker D w x := by
    simp [ker, eq_comm]
  simp_rw [sym]
  exact ker_zero D h hm y x

theorem parseval [Nonempty K] (f : (I → K) → ℂ) :
    let s := (Fintype.card K : ℂ)^Fintype.card I
    (∑ x, (s * f x) * conj (s * f x)) =
    ∑ D ∈ (univ : Finset I).powerset,
      ∑ x, piece f D x * conj (piece f D x) := by
  dsimp only
  simp_rw [← expand]
  apply energy
  · intro D _ h hh x
    unfold piece
    rw [sum_comm]
    simp only [← sum_mul, ker_zero D h hh, zero_mul, sum_const_zero]
  · intro D _ h _ hn x a
    simp only [piece, ker_free D h hn]

theorem low_degree [Nonempty K] {L : Type} (s : Finset L)
    (g : L → (I → K) → ℂ) (S : L → Finset I) (q : ℕ)
    (card : ∀ l ∈ s, (S l).card ≤ q)
    (free : ∀ l ∈ s, ∀ h ∉ S l, ∀ y a,
      g l (update y h a) = g l y)
    (D : Finset I) (big : q < D.card) (x : I → K) :
    piece (fun y => ∑ l ∈ s, g l y) D x = 0 := by
  simp only [piece, mul_sum]
  rw [sum_comm]
  apply sum_eq_zero
  intro l hl
  have bad : ¬D ⊆ S l := fun h =>
    (not_lt_of_ge ((card_le_card h).trans (card l hl))) big
  obtain ⟨i,hi,hn⟩ := not_subset.mp bad
  exact piece_small (g l) D i hi (free l hl i hn) x

#print axioms expand
#print axioms parseval
#print axioms low_degree
end

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem barrier (A P : E →L[ℝ] E) (D : ℕ → E →L[ℝ] E)
    (q : ℕ) (c : ℝ) (hc : 0 ≤ c) (last : ‖P.comp (D q)‖ ≤ 1)
    (high : ∀ x, (c+2) * ‖P x‖ ≤ ‖P (A x)‖)
    (step : ∀ j < q, ∀ x, ∃ u v,
      A (D j x) = D j u + D (j+1) v ∧
      ‖u‖ ≤ c * ‖x‖ ∧ ‖v‖ ≤ ‖x‖) :
    (2:ℝ)^q * ‖P.comp (D 0)‖ ≤ 1 := by
  let B (j : ℕ) := P.comp (D j)
  have inc (j : ℕ) (hj : j < q) :
      2 * ‖B j‖ ≤ ‖B (j+1)‖ := by
    have h : ‖B j‖ ≤
        (c*‖B j‖ + ‖B (j+1)‖) / (c+2) := by
      apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
      intro x
      obtain ⟨u,v,he,hu,hv⟩ := step j hj x
      have a := high (D j x)
      rw [he, map_add] at a
      have b : (c+2) * ‖B j x‖ ≤ ‖B j u‖ + ‖B (j+1) v‖ :=
        a.trans (norm_add_le _ _)
      rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity : 0 < c+2)]
      linarith only [b, (B j).le_opNorm u, (B (j+1)).le_opNorm v,
        mul_le_mul_of_nonneg_left hu (norm_nonneg (B j)),
        mul_le_mul_of_nonneg_left hv (norm_nonneg (B (j+1)))]
    rw [le_div_iff₀ (by positivity : 0 < c+2)] at h
    linarith only [h]
  have loop (j : ℕ) (hj : j ≤ q) : (2:ℝ)^j * ‖B 0‖ ≤ ‖B j‖ := by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [pow_succ', mul_assoc]
      exact (mul_le_mul_of_nonneg_left (ih (by omega))
        (by norm_num)).trans (inc j hj)
  exact (loop q le_rfl).trans last

#print axioms barrier
