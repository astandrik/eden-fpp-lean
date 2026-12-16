import Views01

/-! Stabilization of the two orders of composition at large wall gaps. -/

noncomputable section
namespace EdenForty
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

/-- Levels starting at 5 are strictly above both the block and its seam. -/
def tail01 (r : Row01) : Row01 := r.filter fun p ↦ decide (5 ≤ p.2.1)

private theorem center01_tail_checked (k : Fin 24) (s : Fin 4) :
    tail01 (center01 ((k.val : ℤ)-11) s) =
      tail01 (shiftRow01 ((k.val : ℤ)-11) (free01 s)) := by
  revert k s
  decide +kernel

private theorem free01_range_checked (s : Fin 4) :
    (free01 s).all (fun p ↦ decide (-9 ≤ p.2.1 ∧ p.2.1 ≤ 9)) = true := by
  revert s
  decide +kernel

theorem free01_range (s : Fin 4) (p : ℕ × Pt) (hp : p ∈ free01 s) :
    -9 ≤ p.2.1 ∧ p.2.1 ≤ 9 :=
  of_decide_eq_true (List.all_eq_true.mp (free01_range_checked s) p hp)

private theorem tail01_empty (r : Row01) (hr : ∀ p ∈ r, p.2.1 ≤ 4) :
    tail01 r = [] := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    have hp : ¬ 5 ≤ p.2.1 := by have := hr p (by simp); omega
    have ht := ih (fun t h ↦ hr t (List.mem_cons_of_mem _ h))
    simp only [tail01, List.filter_cons, decide_eq_true_eq, if_neg hp] at ht ⊢
    exact ht

theorem tail01_blank : tail01 blank01 = [] := by decide +kernel

theorem table01_tail (x : ℤ) (s : Fin 4) :
    tail01 (table01 (some (x,s))) = tail01 (shiftRow01 x (free01 s)) := by
  rw [table01]
  split
  · rw [tail01_blank]
    symm
    apply tail01_empty
    intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    have := free01_range s q hq
    change x + q.2.1 ≤ 4
    omega
  · split
    · let k : Fin 24 := ⟨(x+11).toNat, by omega⟩
      have hk : (k.val : ℤ) - 11 = x := by dsimp [k]; omega
      simpa only [hk] using center01_tail_checked k s
    · rfl

theorem table01_floor (a : Atm) (p : ℕ × Pt) (hp : p ∈ table01 a) :
    -2 ≤ p.2.1 := by
  have hb : p ∈ blank01 → -2 ≤ p.2.1 := fun h ↦ (shape01_entry 0 p h).2.1
  rcases a with _ | ⟨x,s⟩
  · exact hb hp
  rw [table01] at hp
  split at hp
  · exact hb hp
  · split at hp
    · let k : Fin 24 := ⟨(x+11).toNat, by omega⟩
      have hk : (k.val : ℤ) - 11 = x := by dsimp [k]; omega
      have hc : p ∈ shape01 (shapeIndex01 k s) := by
        rw [shape01_center, hk]
        exact hp
      have hh := (shape01_entry (shapeIndex01 k s) p hc).2.1
      have hi : (shapeIndex01 k s).val ≤ 96 := by dsimp [shapeIndex01]; omega
      rwa [shapeLo01, if_pos hi] at hh
    · obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
      have := free01_range s q hq
      change -2 ≤ x + q.2.1
      omega

theorem g01_zero_floor (a : Atm) (t : ℝ × Pt) (ht : t ∈ g01 0 a) :
    -2 ≤ t.2.1 := by
  rw [g01, raw01_zero] at ht
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp ht
  exact table01_floor a p hp

/-- Subtract the constant before dropping the lower tail. -/
private theorem act_tail01 (r : Row01) (f : Atm → ℝ) (c : ℝ)
    (low : ∀ p : Pt, p.1 ≤ 4 → f (some p) = c) :
    act (weights01 r) f =
      act (weights01 r) (fun _ ↦ 1) * c +
      act (weights01 (tail01 r)) (fun a ↦ f a - c) := by
  induction r with
  | nil => simp [act, weights01, tail01]
  | cons p r ih =>
    simp only [act, weights01, tail01, List.filter_cons, List.map_cons, List.sum_cons,
      mul_one, decide_eq_true_eq] at ih ⊢
    rw [ih]
    split
    · simp only [List.map_cons, List.sum_cons]
      ring
    · rw [low p.2 (by omega)]
      ring

theorem act_tail01_eq (i : ℤ) (r q : Row01) (f : Atm → ℝ) (c : ℝ)
    (low : ∀ p : Pt, p.1 ≤ i + 4 → f (some p) = c)
    (same : tail01 r = tail01 q) (mass : mass01 r = mass01 q) :
    act (weights01 (shiftRow01 i r)) f = act (weights01 (shiftRow01 i q)) f := by
  have unit : act (weights01 r) (fun _ ↦ 1) = act (weights01 q) (fun _ ↦ 1) := by
    apply mul_right_cancel₀ den01_real_pos.ne'
    rw [act_one01, act_one01, mass]
  have hl : ∀ p : Pt, p.1 ≤ 4 → f (shiftAtm01 i (some p)) = c := by
    intro p hp
    exact low (i+p.1,p.2) (add_le_add le_rfl hp)
  rw [act_shiftRow01, act_shiftRow01, act_tail01 r _ c hl, act_tail01 q _ c hl, same, unit]

/-- Below a constant part of f, the untruncated row can replace the filtered row. -/
theorem g01_free_action (i x : ℤ) (s : Fin 4) (f : Atm → ℝ) (c : ℝ)
    (low : ∀ p : Pt, p.1 ≤ i+4 → f (some p) = c) :
    act (g01 i (some (x,s))) f = act (form01 (freeIndex01 s) x) f := by
  let a : Atm := some (x-i,s)
  have eq : shiftAtm01 (-i) (some (x,s)) = a := by
    simp [a, shiftAtm01, sub_eq_add_neg, add_comm]
  have mass : mass01 (table01 a) = mass01 (shiftRow01 (x-i) (free01 s)) := by
    rw [(table01_safe a).1, mass01_shift, (free01_checked s).1]
  have he := act_tail01_eq i _ _ f c low (table01_tail (x-i) s) mass
  rw [shiftRow01_add, show i+(x-i)=x by omega] at he
  rw [g01, raw01, eq, form01, shape01_free]
  exact he

theorem g01_blank_action (i : ℤ) (f : Atm → ℝ) (c : ℝ)
    (low : ∀ p : Pt, p.1 ≤ i+4 → f (some p) = c) :
    act (g01 i none) f = c := by
  change act (form01 0 i) f = c
  exact act_form01_const 0 i f c (fun p _ hu ↦ low p hu)

/-- Only the lower tail on nonempty atoms matters. Its value need not equal f none. -/
theorem act_g01_low_congr (i j : ℤ) (hi : i ≤ -16) (hj : j ≤ -16) (x : Atm)
    (f : Atm → ℝ) (c : ℝ) (low : ∀ p : Pt, p.1 ≤ -12 → f (some p) = c) :
    act (g01 i x) f = act (g01 j x) f := by
  have l : ∀ p : Pt, p.1 ≤ i+4 → f (some p) = c := fun p h ↦ low p (by omega)
  have r : ∀ p : Pt, p.1 ≤ j+4 → f (some p) = c := fun p h ↦ low p (by omega)
  rcases x with _ | ⟨y,s⟩
  · rw [g01_blank_action i f c l, g01_blank_action j f c r]
  · rw [g01_free_action i y s f c l, g01_free_action j y s f c r]

theorem act_g01_low (i : ℤ) (hi : i ≤ -16) (x : Atm) (f : Atm → ℝ)
    (low : ∀ p : Pt, p.1 ≤ -12 → f (some p) = f none) :
    act (g01 i x) f = act (g01 (-16) x) f :=
  act_g01_low_congr i (-16) hi le_rfl x f (f none) low

theorem g01_low_zero (p : Pt) (hp : p.1 ≤ -12) :
    g01 0 (some p) = g01 0 none := by
  rw [g01, g01, raw01_low 0 p.1 p.2 (by omega), raw01_none]

theorem g01_left_stable (i : ℤ) (hi : i ≤ -16) (x : Atm) (f : Atm → ℝ) :
    act (g01 i x) (fun a ↦ act (g01 0 a) f) =
      act (g01 (-16) x) (fun a ↦ act (g01 0 a) f) := by
  apply act_g01_low i hi
  intro p hp
  rw [g01_low_zero p hp]

theorem g01_right_stable (i : ℤ) (hi : i ≤ -15) (x : Atm) (f : Atm → ℝ) :
    act (g01 0 x) (fun a ↦ act (g01 i a) f) =
      act (g01 0 x) (fun a ↦ act (g01 (-16) a) f) := by
  unfold act
  apply congrArg List.sum
  apply List.map_congr_left
  intro p hp
  have hh := g01_zero_floor x p hp
  have eq : g01 i (some p.2) = g01 (-16) (some p.2) := by
    rw [g01, g01, raw01_free i p.2.1 p.2.2 (by omega),
      raw01_free (-16) p.2.1 p.2.2 (by omega)]
  exact congrArg (fun w ↦ p.1 * act w f) eq

end EdenForty

#check EdenForty.act_g01_low
#check EdenForty.g01_left_stable
#check EdenForty.g01_right_stable
#print axioms EdenForty.table01_tail
#print axioms EdenForty.act_g01_low
#print axioms EdenForty.act_g01_low_congr
#print axioms EdenForty.g01_left_stable
#print axioms EdenForty.g01_right_stable
