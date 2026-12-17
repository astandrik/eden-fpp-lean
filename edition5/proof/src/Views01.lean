import G01Law

/-! Exact normal forms of the exterior views for G01. -/

noncomputable section
namespace EdenForty
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

def shapeIndex01 (k : Fin 24) (s : Fin 4) : Fin 101 :=
  ⟨1 + 4*k.val + s.val, by omega⟩

def freeIndex01 (s : Fin 4) : Fin 101 :=
  ⟨97 + s.val, by omega⟩

def shapeLevel01 (j : Fin 101) : ℤ := (((j.val - 1) / 4 : ℕ) : ℤ) - 11

def shapeTag01 (j : Fin 101) : Fin 4 := ⟨(j.val - 1) % 4, by omega⟩

def freeTag01 (j : Fin 101) : Fin 4 := ⟨(j.val - 97) % 4, by omega⟩

/-- Template 0 is the blank row, 1 through 96 the central rows, 97 through 100 free. -/
def shape01 (j : Fin 101) : Row01 :=
  if j.val = 0 then blank01
  else if j.val ≤ 96 then center01 (shapeLevel01 j) (shapeTag01 j)
  else free01 (freeTag01 j)

theorem shape01_blank : shape01 0 = blank01 := rfl

theorem shape01_center (k : Fin 24) (s : Fin 4) :
    shape01 (shapeIndex01 k s) = center01 ((k.val : ℤ) - 11) s := by
  have hz : (shapeIndex01 k s).val ≠ 0 := by dsimp [shapeIndex01]; omega
  have hu : (shapeIndex01 k s).val ≤ 96 := by dsimp [shapeIndex01]; omega
  have hl : shapeLevel01 (shapeIndex01 k s) = (k.val : ℤ) - 11 := by
    dsimp [shapeLevel01, shapeIndex01]
    omega
  have ht : shapeTag01 (shapeIndex01 k s) = s := by
    apply Fin.ext
    dsimp [shapeTag01, shapeIndex01]
    omega
  rw [shape01, if_neg hz, if_pos hu, hl, ht]

theorem shape01_free (s : Fin 4) : shape01 (freeIndex01 s) = free01 s := by
  have hz : (freeIndex01 s).val ≠ 0 := by dsimp [freeIndex01]; omega
  have hu : ¬(freeIndex01 s).val ≤ 96 := by dsimp [freeIndex01]; omega
  have ht : freeTag01 (freeIndex01 s) = s := by
    apply Fin.ext
    dsimp [freeTag01, freeIndex01]
    omega
  rw [shape01, if_neg hz, if_neg hu, ht]

def form01 (j : Fin 101) (h : ℤ) : Weights :=
  weights01 (shiftRow01 h (shape01 j))

/-- A real input realizing any template and any translate. -/
def sample01 (j : Fin 101) (h : ℤ) : ℤ × Atm :=
  if j.val = 0 then (h, none)
  else if j.val ≤ 96 then (h, some (h + shapeLevel01 j, shapeTag01 j))
  else (h-13, some (h, freeTag01 j))

theorem raw01_none (i : ℤ) : raw01 i none = shiftRow01 i blank01 := rfl

private theorem reduce01 (i x : ℤ) (s : Fin 4) :
    shiftAtm01 (-i) (some (x, s)) = some (x-i, s) := by
  simp [shiftAtm01, sub_eq_add_neg, add_comm]

theorem raw01_low (i x : ℤ) (s : Fin 4) (hl : x-i < -11) :
    raw01 i (some (x,s)) = shiftRow01 i blank01 := by
  rw [raw01, reduce01, table01, if_pos hl]

theorem raw01_center (i x : ℤ) (s : Fin 4) (hl : -11 ≤ x-i) (hu : x-i ≤ 12) :
    raw01 i (some (x,s)) = shiftRow01 i (center01 (x-i) s) := by
  rw [raw01, reduce01, table01, if_neg (not_lt.mpr hl), if_pos hu]

theorem raw01_free (i x : ℤ) (s : Fin 4) (hu : 12 < x-i) :
    raw01 i (some (x,s)) = shiftRow01 x (free01 s) := by
  rw [raw01, reduce01, table01, if_neg (show ¬x-i < -11 by omega), if_neg (not_le.mpr hu),
    shiftRow01_add, show i + (x-i) = x by omega]

theorem raw01_form (i : ℤ) (a : Atm) :
    ∃ (j : Fin 101) (h : ℤ), raw01 i a = shiftRow01 h (shape01 j) := by
  rcases a with _ | ⟨x,s⟩
  · exact ⟨0, i, raw01_none i⟩
  by_cases hl : x-i < -11
  · exact ⟨0, i, raw01_low i x s hl⟩
  by_cases hu : x-i ≤ 12
  · let k : Fin 24 := ⟨(x-i+11).toNat, by omega⟩
    have hk : (k.val : ℤ) - 11 = x-i := by dsimp [k]; omega
    refine ⟨shapeIndex01 k s, i, ?_⟩
    rw [shape01_center, hk, raw01_center i x s (by omega) hu]
  · refine ⟨freeIndex01 s, x, ?_⟩
    rw [shape01_free, raw01_free i x s (by omega)]

theorem sample01_raw (j : Fin 101) (h : ℤ) :
    raw01 (sample01 j h).1 (sample01 j h).2 = shiftRow01 h (shape01 j) := by
  unfold sample01 shape01
  split
  · exact raw01_none h
  · split
    · have hb : -11 ≤ shapeLevel01 j ∧ shapeLevel01 j ≤ 12 := by
        unfold shapeLevel01
        omega
      change raw01 h (some (h + shapeLevel01 j, shapeTag01 j)) = _
      rw [raw01_center _ _ _ (by omega) (by omega), show h+shapeLevel01 j-h = shapeLevel01 j by omega]
    · exact raw01_free (h-13) h (freeTag01 j) (by omega)

theorem sample01_exact (j : Fin 101) (h : ℤ) :
    g01 (sample01 j h).1 (sample01 j h).2 = form01 j h := by
  rw [g01, sample01_raw, form01]

theorem shape01_mass (j : Fin 101) : mass01 (shape01 j) = den01 := by
  have h := (raw01_checked (sample01 j 0).1 (sample01 j 0).2).1
  rw [sample01_raw, mass01_shift] at h
  exact h

theorem form01_unit (j : Fin 101) (h : ℤ) :
    act (form01 j h) (fun _ ↦ 1) = 1 := by
  rw [← sample01_exact]
  exact growth01.unit _ _

theorem form01_positive (j : Fin 101) (h : ℤ) (t : ℝ × Pt) (ht : t ∈ form01 j h) :
    0 ≤ t.1 := by
  rw [← sample01_exact] at ht
  exact growth01.positive _ _ t ht

theorem view01_iff (P : ((Atm → ℝ) → ℝ) → Prop) :
    (∀ v, P (fun f ↦ view g01 f v)) ↔
    P (fun f ↦ f none) ∧ ∀ j h, P (act (form01 j h)) := by
  constructor
  · intro H
    refine ⟨H none, fun j h ↦ ?_⟩
    rw [← sample01_exact]
    exact H (some (sample01 j h))
  · rintro ⟨empty, forms⟩ (_ | ⟨i,a⟩)
    · exact empty
    · change P (act (g01 i a))
      obtain ⟨j,h,e⟩ := raw01_form i a
      rw [g01, e]
      exact forms j h

/-- Smaller per-template bounds improve the clipping interval. -/
def shapeLo01 (j : Fin 101) : ℤ := if j.val ≤ 96 then -2 else -9

def shapeHi01 (j : Fin 101) : ℤ :=
  if j.val = 0 then 4
  else if j.val ≤ 96 then max 4 (shapeLevel01 j + 9)
  else 9

theorem shape01_bounds (j : Fin 101) : -9 ≤ shapeLo01 j ∧ shapeHi01 j ≤ 21 := by
  revert j
  decide +kernel

private def entry01 (j : Fin 101) (p : ℕ × Pt) : Bool :=
  decide (0 < p.1 ∧ shapeLo01 j ≤ p.2.1 ∧ p.2.1 ≤ shapeHi01 j ∧
    (2 ≤ p.2.2.val → -2 ≤ p.2.1 ∧ p.2.1 ≤ 3) ∧ (97 ≤ j.val → p.2.2.val ≤ 1))

private theorem shape01_checked (j : Fin 101) :
    (shape01 j).all (entry01 j) = true := by
  revert j
  decide +kernel

theorem shape01_entry (j : Fin 101) (p : ℕ × Pt) (hp : p ∈ shape01 j) :
    0 < p.1 ∧ shapeLo01 j ≤ p.2.1 ∧ p.2.1 ≤ shapeHi01 j ∧
    (2 ≤ p.2.2.val → -2 ≤ p.2.1 ∧ p.2.1 ≤ 3) ∧ (97 ≤ j.val → p.2.2.val ≤ 1) := by
  exact of_decide_eq_true (List.all_eq_true.mp (shape01_checked j) p hp)

theorem shape01_support (j : Fin 101) (p : ℕ × Pt) (hp : p ∈ shape01 j) :
    -9 ≤ p.2.1 ∧ p.2.1 ≤ 21 := by
  obtain ⟨_,hl,hu,_⟩ := shape01_entry j p hp
  exact ⟨(shape01_bounds j).1.trans hl, hu.trans (shape01_bounds j).2⟩

theorem form01_entry (j : Fin 101) (h : ℤ) (t : ℝ × Pt) (ht : t ∈ form01 j h) :
    0 < t.1 ∧ h + shapeLo01 j ≤ t.2.1 ∧ t.2.1 ≤ h + shapeHi01 j ∧
    (2 ≤ t.2.2.val → h-2 ≤ t.2.1 ∧ t.2.1 ≤ h+3) ∧ (97 ≤ j.val → t.2.2.val ≤ 1) := by
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp ht
  obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hp
  obtain ⟨hpos,hl,hu,hmark,hfree⟩ := shape01_entry j q hq
  refine ⟨div_pos (Nat.cast_pos.mpr hpos) den01_real_pos, add_le_add le_rfl hl,
    add_le_add le_rfl hu, ?_, hfree⟩
  change 2 ≤ q.2.2.val → h-2 ≤ h + q.2.1 ∧ h + q.2.1 ≤ h+3
  omega

theorem form01_support (j : Fin 101) (h : ℤ) (t : ℝ × Pt) (ht : t ∈ form01 j h) :
    h-9 ≤ t.2.1 ∧ t.2.1 ≤ h+21 := by
  obtain ⟨_,hl,hu,_⟩ := form01_entry j h t ht
  have := shape01_bounds j
  omega

theorem act_form01_shift (j : Fin 101) (h : ℤ) (f : Atm → ℝ) :
    act (form01 j h) f = act (weights01 (shape01 j)) (fun a ↦ f (shiftAtm01 h a)) :=
  act_shiftRow01 _ _ _

theorem act_form01_congr (j : Fin 101) (h : ℤ) (f g : Atm → ℝ)
    (eq : ∀ p : Pt, h + shapeLo01 j ≤ p.1 → p.1 ≤ h + shapeHi01 j →
      f (some p) = g (some p)) :
    act (form01 j h) f = act (form01 j h) g := by
  unfold act
  apply congrArg List.sum
  apply List.map_congr_left
  intro p hp
  obtain ⟨_,hl,hu,_⟩ := form01_entry j h p hp
  exact congrArg (p.1 * ·) (eq p.2 hl hu)

private theorem act_constant01 (c : ℝ) (w : Weights) :
    act w (fun _ ↦ c) = act w (fun _ ↦ 1) * c := by
  induction w with
  | nil => simp [act]
  | cons p u ih =>
    simp only [act, List.map_cons, List.sum_cons, mul_one] at ih ⊢
    rw [ih, add_mul]

theorem act_form01_const (j : Fin 101) (h : ℤ) (f : Atm → ℝ) (c : ℝ)
    (eq : ∀ p : Pt, h + shapeLo01 j ≤ p.1 → p.1 ≤ h + shapeHi01 j → f (some p) = c) :
    act (form01 j h) f = c := by
  rw [act_form01_congr j h f (fun _ ↦ c) eq, act_constant01, form01_unit, one_mul]

theorem act_form01_below (j : Fin 101) (h L : ℤ) (f : Atm → ℝ) (a : ℝ)
    (lo : ∀ p : Pt, p.1 < L → f (some p) = a) (hh : h + shapeHi01 j < L) :
    act (form01 j h) f = a := by
  exact act_form01_const j h f a (fun p _ hu ↦ lo p (hu.trans_lt hh))

theorem act_form01_above (j : Fin 101) (h U : ℤ) (f : Atm → ℝ) (b : ℝ)
    (hi : ∀ p : Pt, U < p.1 → f (some p) = b) (hh : U < h + shapeLo01 j) :
    act (form01 j h) f = b := by
  exact act_form01_const j h f b (fun p hl _ ↦ hi p (hh.trans_le hl))

/-- Exact reduction for any windows covering all shifts meeting the read interval.
Both exterior tail values are attained, independently of the value at none. -/
theorem view01_window_iff (f : Atm → ℝ) (L U : ℤ) (a b : ℝ)
    (lo : ∀ p : Pt, p.1 < L → f (some p) = a)
    (hi : ∀ p : Pt, U < p.1 → f (some p) = b)
    (left right : Fin 101 → ℤ)
    (small : ∀ j, left j ≤ L - shapeHi01 j)
    (large : ∀ j, U - shapeLo01 j ≤ right j)
    (P : ℝ → Prop) :
    (∀ v, P (view g01 f v)) ↔
    P (f none) ∧ P a ∧ P b ∧
    ∀ j, ∀ h ∈ Finset.Icc (left j) (right j), P (act (form01 j h) f) := by
  refine (view01_iff (fun A ↦ P (A f))).trans ?_
  constructor
  · rintro ⟨empty,H⟩
    refine ⟨empty, ?_, ?_, fun j h _ ↦ H j h⟩
    · have ha := H 0 (L-22)
      have hb := shape01_bounds 0
      rw [act_form01_below _ _ L f a lo (by omega)] at ha
      exact ha
    · have ha := H 0 (U+10)
      have hb := shape01_bounds 0
      rw [act_form01_above _ _ U f b hi (by omega)] at ha
      exact ha
  · rintro ⟨empty,ha,hb,H⟩
    refine ⟨empty, fun j h ↦ ?_⟩
    by_cases hl : h < left j
    · have := small j
      rw [act_form01_below _ _ L f a lo (by omega)]
      exact ha
    by_cases hu : right j < h
    · have := large j
      rw [act_form01_above _ _ U f b hi (by omega)]
      exact hb
    exact H j h (Finset.mem_Icc.mpr ⟨not_lt.mp hl, not_lt.mp hu⟩)

theorem view01_tight_iff (f : Atm → ℝ) (L U : ℤ) (a b : ℝ)
    (lo : ∀ p : Pt, p.1 < L → f (some p) = a)
    (hi : ∀ p : Pt, U < p.1 → f (some p) = b)
    (P : ℝ → Prop) :
    (∀ v, P (view g01 f v)) ↔
    P (f none) ∧ P a ∧ P b ∧ ∀ j,
      ∀ h ∈ Finset.Icc (L - shapeHi01 j) (U - shapeLo01 j), P (act (form01 j h) f) :=
  view01_window_iff f L U a b lo hi (fun j ↦ L - shapeHi01 j) (fun j ↦ U - shapeLo01 j)
    (fun _ ↦ le_rfl) (fun _ ↦ le_rfl) P

theorem view01_finite_iff (f : Atm → ℝ) (L U : ℤ) (a b : ℝ)
    (lo : ∀ p : Pt, p.1 < L → f (some p) = a)
    (hi : ∀ p : Pt, U < p.1 → f (some p) = b)
    (P : ℝ → Prop) :
    (∀ v, P (view g01 f v)) ↔
    P (f none) ∧ P a ∧ P b ∧ ∀ j,
      ∀ h ∈ Finset.Icc (L-21) (U+9), P (act (form01 j h) f) := by
  apply view01_window_iff f L U a b lo hi (fun _ ↦ L-21) (fun _ ↦ U+9) _ _ P
  · intro j
    have := shape01_bounds j
    omega
  · intro j
    have := shape01_bounds j
    omega

end EdenForty

#check EdenForty.view01_iff
#check EdenForty.view01_finite_iff
#print axioms EdenForty.view01_iff
#print axioms EdenForty.sample01_exact
#print axioms EdenForty.shape01_support
#print axioms EdenForty.shape01_mass
#print axioms EdenForty.view01_finite_iff
#print axioms EdenForty.view01_tight_iff
