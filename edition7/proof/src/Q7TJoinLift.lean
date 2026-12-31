import Q7TJoinTail

/-! From exact integer comparisons in a small window to all real-valued gluing identities. -/
noncomputable section
namespace EdenQuad.Paid
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 10000

theorem joinDen01_ne : (joinDen01 : ℝ) ≠ 0 := by
  norm_num [joinDen01]

/-- Clear both denominators without any restriction on the weights or the first argument. -/
theorem act_join01 (r : Row01) (a : Atm) :
    act (weights01 r) (join01 a) * (joinDen01 : ℝ) * den01 =
      (score01 r (fun p ↦ joinInt01 a (some p)) : ℝ) := by
  induction r with
  | nil => simp [weights01, act, score01]
  | cons p r ih =>
    simp only [act, weights01, List.map_cons, List.sum_cons] at ih ⊢
    rw [add_mul, add_mul, ih, score01, Int.cast_add, Int.cast_mul, Int.cast_natCast]
    congr 1
    rw [join01, mul_assoc _ (_ / _) _, div_mul_cancel₀ _ joinDen01_ne,
      div_mul_eq_mul_div, div_mul_cancel₀ _ den01_real_pos.ne']

namespace Join

abbrev Window (u : Msk) : Prop :=
  ∀ (x y : ℤ) (s t : Fin 4), -12 ≤ x → x ≤ 13 → x ≤ y → y < x + 25 →
    OK u (some (x,s)) (some (y,t))

theorem ordered (u : Msk) (win : Window u) (x y : ℤ) (s t : Fin 4) (hx : -12 ≤ x) (hxy : x ≤ y) :
    OK u (some (x,s)) (some (y,t)) := by
  by_cases hd : x + 25 ≤ y
  · exact far u x y s t hx hd
  by_cases hi : x ≤ 13
  · exact win x y s t hx hi hxy (by omega)
  exact anchored u x y s t (by omega) hxy (win 13 (13+(y-x)) s t
    (by omega) (by omega) (by omega) (by omega))

theorem at_zero (u : Msk) (win : Window u) (a b : Atm) : OK u a b := by
  unfold OK
  rw [← canon_value u a b, ← canon_value u b a]
  rcases le_total (canon a).1 (canon b).1 with h | h
  · exact ordered u win _ _ (canon a).2 (canon b).2 (canon_floor a) h
  · exact (ordered u win _ _ (canon b).2 (canon a).2 (canon_floor b) h).symm

theorem at_height (u : Msk) (i : ℤ) (a b : Atm) :
    score01 (raw01 u i b) (fun p ↦ joinInt01 a (some p)) =
      i * joinDen01 * den01 + value u (shiftAtm01 (-i) a) (shiftAtm01 (-i) b) := by
  have h := join_shift i (shiftAtm01 (-i) a) (table01 u (shiftAtm01 (-i) b))
  rw [shiftAtm01_add, add_neg_cancel, shiftAtm01_zero, (table01_safe u _).1] at h
  exact h

theorem of_window (win : ∀ u, Window u) : Glue G join01 where
  blank := by
    rintro (_ | ⟨x,s⟩)
    · simp [join01, joinInt01, ht]
    · simp only [join01, joinInt01, ht, Int.cast_mul]
      exact (div_eq_iff joinDen01_ne).2 rfl
  symm := by
    intro a b
    rw [join01, join01, int_symm a b]
  step := by
    intro i a b
    apply mul_right_cancel₀ joinDen01_ne
    apply mul_right_cancel₀ den01_real_pos.ne'
    have h := at_zero (cls i) (win (cls i)) (shiftAtm01 (-i.h) a) (shiftAtm01 (-i.h) b)
    unfold OK at h
    unfold G lift
    rw [act_join01, act_join01, at_height, at_height, h]

end Join
end EdenQuad.Paid
#print axioms EdenQuad.Paid.act_join01
#print axioms EdenQuad.Paid.Join.of_window
