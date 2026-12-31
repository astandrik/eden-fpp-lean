import Q7TFacts

/-! Translation identities and growth of the four explicit transition tables. -/

noncomputable section
namespace EdenQuad.Paid
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 8192

@[simp] theorem shiftAtm01_zero (a : Atm) : shiftAtm01 0 a = a := by
  cases a <;> simp [shiftAtm01]

@[simp] theorem shiftRow01_zero (r : Row01) : shiftRow01 0 r = r := by
  simp [shiftRow01]

theorem shiftAtm01_add (i j : ℤ) (a : Atm) :
    shiftAtm01 i (shiftAtm01 j a) = shiftAtm01 (i + j) a := by
  cases a <;> simp [shiftAtm01, add_assoc]

theorem shiftRow01_add (i j : ℤ) (r : Row01) :
    shiftRow01 i (shiftRow01 j r) = shiftRow01 (i + j) r := by
  simp [shiftRow01, List.map_map, Function.comp_def, add_assoc]

@[simp] theorem raw01_zero (u : Msk) (a : Atm) : raw01 u 0 a = table01 u a := by
  simp [raw01]

theorem raw01_shift (u : Msk) (j i : ℤ) (a : Atm) :
    raw01 u (j+i) (shiftAtm01 j a) = shiftRow01 j (raw01 u i a) := by
  rw [raw01, shiftAtm01_add, show -(j+i)+j = -i by omega, raw01, shiftRow01_add]

theorem act_shiftRow01 (i : ℤ) (r : Row01) (f : Atm → ℝ) :
    act (weights01 (shiftRow01 i r)) f =
      act (weights01 r) (fun a ↦ f (shiftAtm01 i a)) := by
  simp [act, weights01, shiftRow01, shiftAtm01, List.map_map, Function.comp_def]

theorem act_lift_shift (u : Msk) (j i : ℤ) (a : Atm) (f : Atm → ℝ) :
    act (lift u (j+i) (shiftAtm01 j a)) f =
      act (lift u i a) (fun t ↦ f (shiftAtm01 j t)) := by
  rw [lift, raw01_shift, act_shiftRow01]
  rfl

theorem mass01_shift (i : ℤ) (r : Row01) : mass01 (shiftRow01 i r) = mass01 r := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    simp only [mass01, shiftRow01, List.map_cons, score01] at ih ⊢
    rw [ih]

theorem mean01_shift (i : ℤ) (r : Row01) :
    mean01 (shiftRow01 i r) = i * mass01 r + mean01 r := by
  induction r with
  | nil => simp [mean01, mass01, score01, shiftRow01]
  | cons p r ih =>
    simp only [mean01, mass01, shiftRow01, List.map_cons, score01] at ih ⊢
    rw [ih]
    ring

private theorem excess_sq_le (z : ℤ) : max z 0 ^ 2 ≤ z ^ 2 := by
  rcases le_total z 0 with h | h
  · rw [max_eq_right h]
    simpa using sq_nonneg z
  · rw [max_eq_left h]

theorem excess01_shift_le (x : ℤ) (r : Row01) :
    excess01 (shiftRow01 x r) ≤
      square01 r + 2 * (x - 4) * mean01 r + (x - 4)^2 * mass01 r := by
  induction r with
  | nil => simp [excess01, square01, mean01, mass01, score01, shiftRow01]
  | cons p r ih =>
    simp only [excess01, square01, mean01, mass01, shiftRow01, List.map_cons, score01] at ih ⊢
    refine le_trans (add_le_add
      (mul_le_mul_of_nonneg_left (excess_sq_le (x + p.2.1 - 4)) (Int.natCast_nonneg p.1)) ih) ?_
    exact le_of_eq (by ring)

/-- The sentinel has the same excess as the empty input and imposes the floor. -/
def source01 : Atm → ℤ
  | none => -2
  | some p => p.1

theorem free01_safe (x : ℤ) (s : Fin 4) (hx : 12 < x) :
    Safe01 x (shiftRow01 x (free01 s)) := by
  obtain ⟨m, h, q⟩ := free01_checked s
  refine ⟨(mass01_shift x _).trans m, ?_, ?_⟩
  · rw [mean01_shift, m, h, add_zero, max_eq_left (show -2 ≤ x by omega)]
  · refine (excess01_shift_le x _).trans ?_
    rw [m, h, mul_zero, add_zero, max_eq_left (show 0 ≤ x - 4 by omega)]
    rw [add_mul, add_comm]
    exact add_le_add le_rfl q

theorem table01_safe (u : Msk) (a : Atm) : Safe01 (source01 a) (table01 u a) := by
  rcases a with _ | ⟨x,s⟩
  · exact blank01_safe u
  change Safe01 x (table01 u (some (x,s)))
  rw [table01]
  split
  · obtain ⟨m,h,q⟩ := blank01_safe u
    refine ⟨m, ?_, ?_⟩
    · rw [max_eq_right (show x ≤ -2 by omega)]
      simpa only [max_self] using h
    · rw [max_eq_right (show x-4 ≤ 0 by omega)]
      rw [max_eq_right (show (-2 : ℤ)-4 ≤ 0 by decide)] at q
      exact q
  · split
    · let j : Fin 24 := ⟨(x+11).toNat, by omega⟩
      have hj : (j.val : ℤ) - 11 = x := by dsimp [j]; omega
      simpa only [hj] using center01_checked u j s
    · exact free01_safe x s (by omega)

theorem raw01_checked (u : Msk) (i : ℤ) (a : Atm) :
    mass01 (raw01 u i a) = den01 ∧
    (i + max (source01 (shiftAtm01 (-i) a)) (-2)) * den01 ≤ mean01 (raw01 u i a) := by
  obtain ⟨m,h,_⟩ := table01_safe u (shiftAtm01 (-i) a)
  rw [raw01, mass01_shift, mean01_shift, m, add_mul]
  exact ⟨rfl, add_le_add le_rfl h⟩

theorem raw01_rises (u : Msk) (i : ℤ) (x : Pt) :
    x.1 * den01 ≤ mean01 (raw01 u i (some x)) := by
  refine le_trans ?_ (raw01_checked u i (some x)).2
  apply mul_le_mul_of_nonneg_right _ (Int.natCast_nonneg den01)
  change x.1 ≤ i + max (-i + x.1) (-2)
  omega

theorem raw01_floor (u : Msk) (i : ℤ) (a : Atm) :
    (i-2) * den01 ≤ mean01 (raw01 u i a) := by
  refine le_trans ?_ (raw01_checked u i a).2
  apply mul_le_mul_of_nonneg_right _ (Int.natCast_nonneg den01)
  omega

theorem den01_real_pos : (0 : ℝ) < den01 := by exact_mod_cast den01_pos

/-- Evaluate an integer linear form without real arithmetic in the table. -/
theorem act_weights01 (r : Row01) (f : Pt → ℤ) (g : Atm → ℝ)
    (hf : ∀ p, g (some p) = (f p : ℝ)) :
    act (weights01 r) g * den01 = (score01 r f : ℝ) := by
  induction r with
  | nil => simp [weights01, act, score01]
  | cons p r ih =>
    simp only [act, weights01, List.map_cons, List.sum_cons] at ih ⊢
    rw [add_mul, ih, hf, score01, Int.cast_add, Int.cast_mul, Int.cast_natCast]
    rw [div_mul_eq_mul_div, div_mul_cancel₀ _ den01_real_pos.ne']

theorem act_one01 (r : Row01) :
    act (weights01 r) (fun _ ↦ 1) * den01 = (mass01 r : ℝ) :=
  act_weights01 r (fun _ ↦ 1) _ (by simp)

theorem act_ht01 (r : Row01) :
    act (weights01 r) ht * den01 = (mean01 r : ℝ) :=
  act_weights01 r Prod.fst _ (by intro p; rfl)


theorem growth : Growth G where
  positive := by
    intro i a t ht'
    obtain ⟨p, _, rfl⟩ := List.mem_map.mp ht'
    exact div_nonneg (Nat.cast_nonneg _) den01_real_pos.le
  unit := by
    intro i a
    apply mul_right_cancel₀ den01_real_pos.ne'
    rw [G, lift, act_one01, (raw01_checked (cls i) i.h a).1, Int.cast_natCast, one_mul]
  rises := by
    intro i x
    apply le_of_mul_le_mul_right _ den01_real_pos
    rw [G, lift, act_ht01, ht]
    exact_mod_cast raw01_rises (cls i) i.h x
  floor := by
    intro i a
    apply le_of_mul_le_mul_right _ den01_real_pos
    change _ ≤ act (weights01 (raw01 0 i a)) ht * _
    rw [act_ht01]
    exact_mod_cast raw01_floor 0 i a

end EdenQuad.Paid
#check EdenQuad.Paid.growth
#print axioms EdenQuad.Paid.growth
