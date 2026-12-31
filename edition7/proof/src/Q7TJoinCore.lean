import Q7TJoinData
import Q7TFacts

/-! The integer finite gluing test at height zero. -/
namespace EdenQuad.Paid.Join
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 10000000

def value (u : Msk) (a b : Atm) : ℤ :=
  score01 (table01 u b) (fun p ↦ joinInt01 a (some p))

abbrev OK (u : Msk) (a b : Atm) : Prop := value u a b = value u b a

abbrev Cell (u : Msk) (x : ℤ) (d : ℕ) (s t : Fin 4) : Prop :=
  OK u (some (x,s)) (some (x+d,t))

theorem b_finite : ∀ (q : Fin 17) (s t : Fin 4),
    joinB01 s t ((q.val : ℤ)-8) = joinB01 t s (8-(q.val : ℤ)) := by
  decide +kernel

theorem b_zero (s t : Fin 4) {d : ℤ} (h : 8 < d ∨ d < -8) :
    joinB01 s t d = 0 := by
  rw [joinB01, if_neg (by omega)]

theorem b_symm (s t : Fin 4) (d : ℤ) : joinB01 s t d = joinB01 t s (-d) := by
  by_cases h : 8 < d ∨ d < -8
  · rw [b_zero s t h, b_zero t s (by omega)]
  let q : Fin 17 := ⟨(d+8).toNat, by omega⟩
  have hq : (q.val : ℤ)-8 = d := by dsimp [q]; omega
  have hr : 8-(q.val : ℤ) = -d := by omega
  simpa only [hq, hr] using b_finite q s t

theorem int_symm (a b : Atm) : joinInt01 a b = joinInt01 b a := by
  rcases a with _ | ⟨x,s⟩ <;> rcases b with _ | ⟨y,t⟩
  · rfl
  · rfl
  · rfl
  · simp only [joinInt01]
    rw [max_comm, b_symm s t, neg_sub]

theorem int_far (x y : ℤ) (s t : Fin 4) (gap : x + 9 ≤ y) :
    joinInt01 (some (x,s)) (some (y,t)) = y * joinDen01 := by
  simp only [joinInt01]
  rw [max_eq_right (by omega), b_zero s t (by omega), add_zero]

/-- The second slot is in the support of a transition and can never be empty. -/
theorem int_shift (j : ℤ) (a : Atm) (p : Pt) :
    joinInt01 (shiftAtm01 j a) (some (j+p.1,p.2)) =
      j * joinDen01 + joinInt01 a (some p) := by
  rcases a with _ | ⟨x,s⟩
  · simp only [shiftAtm01, Option.map_none, joinInt01, add_mul]
  · simp only [shiftAtm01, Option.map_some, joinInt01]
    rw [show max (j+x) (j+p.1) = j + max x p.1 by omega, add_sub_add_left_eq_sub, add_mul]
    ring

end EdenQuad.Paid.Join
#print axioms EdenQuad.Paid.Join.int_symm
