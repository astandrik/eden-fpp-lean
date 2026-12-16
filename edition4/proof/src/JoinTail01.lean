import JoinCore01
import G01Law

/-! Support, empty inputs, large gaps and free translations for the weighted join. -/
namespace EdenForty.Join
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 12000

theorem blank_span : ∀ p ∈ blank01, -2 ≤ p.2.1 ∧ p.2.1 ≤ 4 := by
  decide +kernel

theorem free_span : ∀ (s : Fin 4), ∀ p ∈ free01 s, -9 ≤ p.2.1 ∧ p.2.1 ≤ 9 := by
  decide +kernel

theorem center_span : ∀ (i : Fin 24) (s : Fin 4),
    ∀ p ∈ center01 ((i.val : ℤ)-11) s,
    -2 ≤ p.2.1 ∧ p.2.1 ≤ max 4 ((i.val : ℤ)-11+9) := by
  decide +kernel

theorem table_free (x : ℤ) (s : Fin 4) (hx : 12 < x) :
    table01 (some (x,s)) = shiftRow01 x (free01 s) := by
  rw [table01, if_neg (by omega), if_neg (by omega)]

theorem high_span (x : ℤ) (s : Fin 4) (hx : 12 < x) :
    ∀ p ∈ table01 (some (x,s)), x - 9 ≤ p.2.1 ∧ p.2.1 ≤ x + 9 := by
  rw [table_free x s hx]
  intro p hp
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
  have e := free_span s q hq
  change x - 9 ≤ x + q.2.1 ∧ x + q.2.1 ≤ x + 9
  omega

theorem span (x : ℤ) (s : Fin 4) :
    ∀ p ∈ table01 (some (x,s)), -2 ≤ p.2.1 ∧ p.2.1 ≤ max 4 (x+9) := by
  by_cases hi : 12 < x
  · intro p hp
    have h := high_span x s hi p hp
    omega
  rw [table01]
  split
  · intro p hp
    have h := blank_span p hp
    omega
  · rw [if_pos (by omega)]
    let i : Fin 24 := ⟨(x+11).toNat, by omega⟩
    have e : (i.val : ℤ) - 11 = x := by dsimp [i]; omega
    simpa only [e] using center_span i s

theorem minimum (a : Atm) : ∀ p ∈ table01 a, -2 ≤ p.2.1 := by
  rcases a with _ | ⟨x,s⟩
  · exact fun p hp ↦ (blank_span p hp).1
  · exact fun p hp ↦ (span x s p hp).1

theorem score_eq (r : Row01) (f g : Pt → ℤ)
    (eq : ∀ p ∈ r, f p.2 = g p.2) : score01 r f = score01 r g := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    rw [score01, score01, eq p (List.mem_cons_self ..),
      ih (fun q hq ↦ eq q (List.mem_cons_of_mem _ hq))]

theorem score_mul (r : Row01) (f : Pt → ℤ) (c : ℤ) :
    score01 r (fun p ↦ f p * c) = score01 r f * c := by
  induction r with
  | nil => simp [score01]
  | cons p r ih =>
    rw [score01, ih, score01]
    ring

theorem score_const (r : Row01) (c : ℤ) :
    score01 r (fun _ ↦ c) = mass01 r * c := by
  simpa only [one_mul, mass01] using score_mul r (fun _ ↦ 1) c

/-- The low sentinel is indistinguishable from an empty input in either slot. -/
def canon : Atm → Pt
  | none => (-12,0)
  | some (x,s) => (max x (-12),s)

theorem canon_floor (a : Atm) : -12 ≤ (canon a).1 := by
  rcases a with _ | ⟨x,s⟩
  · exact le_rfl
  · exact le_max_right _ _

theorem canon_table (a : Atm) : table01 (some (canon a)) = table01 a := by
  rcases a with _ | ⟨x,s⟩
  · rfl
  · by_cases h : -12 ≤ x
    · simp only [canon, max_eq_left h]
    · rw [canon, max_eq_right (by omega), table01, if_pos (by decide),
        table01, if_pos (by omega)]

theorem canon_join (a : Atm) (p : Pt) (hp : -2 ≤ p.1) :
    joinInt01 (some (canon a)) (some p) = joinInt01 a (some p) := by
  rcases p with ⟨y,t⟩
  change -2 ≤ y at hp
  rcases a with _ | ⟨x,s⟩
  · exact int_far (-12) y 0 t (by omega)
  · by_cases h : -12 ≤ x
    · simp only [canon, max_eq_left h]
    · rw [canon, max_eq_right (by omega),
        int_far (-12) y s t (by omega), int_far x y s t (by omega)]

theorem canon_value (a b : Atm) : value (some (canon a)) (some (canon b)) = value a b := by
  unfold value
  rw [canon_table]
  exact score_eq _ _ _ fun p hp ↦ canon_join a p.2 (minimum b p hp)

theorem free_mean (y : ℤ) (t : Fin 4) (hy : 12 < y) :
    mean01 (table01 (some (y,t))) = y * den01 := by
  obtain ⟨m,h,_⟩ := free01_checked t
  rw [table_free y t hy, mean01_shift, m, h, add_zero]

/-- When the gap exceeds the window, both averaged costs equal the larger threshold. -/
theorem far (x y : ℤ) (s t : Fin 4) (hx : -12 ≤ x) (hgap : x + 25 ≤ y) :
    OK (some (x,s)) (some (y,t)) := by
  have hy : 12 < y := by omega
  have left : value (some (x,s)) (some (y,t)) =
      mean01 (table01 (some (y,t))) * joinDen01 := by
    unfold value mean01
    rw [← score_mul]
    apply score_eq
    intro p hp
    have h := high_span y t hy p hp
    exact int_far x p.2.1 s p.2.2 (by omega)
  have right : value (some (y,t)) (some (x,s)) =
      mass01 (table01 (some (x,s))) * (y * joinDen01) := by
    unfold value
    rw [← score_const]
    apply score_eq
    intro p hp
    have h := span x s p hp
    rw [int_symm]
    exact int_far p.2.1 y p.2.2 t (by omega)
  unfold OK
  rw [left, right, free_mean y t hy, (table01_safe _).1]
  ring

theorem join_shift (i : ℤ) (a : Atm) (r : Row01) :
    score01 (shiftRow01 i r) (fun p ↦ joinInt01 (shiftAtm01 i a) (some p)) =
      i * joinDen01 * mass01 r + score01 r (fun p ↦ joinInt01 a (some p)) := by
  induction r with
  | nil => simp [score01, shiftRow01, mass01]
  | cons p r ih =>
    simp only [shiftRow01, List.map_cons, mass01, score01] at ih ⊢
    rw [ih, int_shift]
    ring

theorem free_shift (j x y : ℤ) (s t : Fin 4) (hy : 12 < y) (hj : 12 < j+y) :
    value (some (j+x,s)) (some (j+y,t)) =
      j * joinDen01 * den01 + value (some (x,s)) (some (y,t)) := by
  have tbl : table01 (some (j+y,t)) = shiftRow01 j (table01 (some (y,t))) := by
    rw [table_free _ t hj, table_free _ t hy, shiftRow01_add]
  unfold value
  rw [tbl]
  have e := join_shift j (some (x,s)) (table01 (some (y,t)))
  rw [(table01_safe _).1] at e
  exact e

theorem anchored (x y : ℤ) (s t : Fin 4) (hx : 13 < x) (hxy : x ≤ y)
    (base : OK (some (13,s)) (some (13+(y-x),t))) : OK (some (x,s)) (some (y,t)) := by
  have l := free_shift (x-13) 13 (13+(y-x)) s t (by omega) (by omega)
  have r := free_shift (x-13) (13+(y-x)) 13 t s (by omega) (by omega)
  have ex : x-13+13 = x := by omega
  have ey : x-13+(13+(y-x)) = y := by omega
  unfold OK at *
  rw [ex, ey] at l r
  rw [l, r, base]

end EdenForty.Join
#print axioms EdenForty.Join.far
#print axioms EdenForty.Join.anchored
#print axioms EdenForty.Join.canon_value
