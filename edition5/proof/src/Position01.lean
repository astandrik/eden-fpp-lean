import Views01

/-! Physical step and signed coordinates of an atom, in the order used by the
three-channel contact matrix. -/

noncomputable section
namespace EdenForty
set_option autoImplicit false

def pos01 (x : Atm) (t : ℤ) (c : ℕ) : ℤ :=
  match x with
  | none => if c = 0 then 1 else 0
  | some (s,u) =>
    if c = 0 then (if s ≤ t then 1 else 0)
    else if s = t then
      if c = 1 then (if u.val = 0 then -1 else if u.val = 1 then 1 else 0)
      else if c = 2 then (if u.val = 2 then -1 else if u.val = 3 then 1 else 0)
      else 0
    else 0

theorem pos01_none (t : ℤ) (c : ℕ) : pos01 none t c = if c = 0 then 1 else 0 := rfl

theorem pos01_step (p : Pt) (t : ℤ) :
    pos01 (some p) t 0 = if p.1 ≤ t then 1 else 0 := by
  rcases p with ⟨x,s⟩
  simp [pos01]

theorem pos01_shift (h : ℤ) (a : Atm) (t : ℤ) (c : ℕ) :
    pos01 (shiftAtm01 h a) t c = pos01 a (t-h) c := by
  rcases a with _ | ⟨x,s⟩
  · rfl
  · simp only [shiftAtm01, Option.map_some, pos01, show h+x ≤ t ↔ x ≤ t-h by omega,
      show h+x = t ↔ x = t-h by omega]

theorem pos01_before (p : Pt) (t : ℤ) (c : ℕ) (h : t < p.1) :
    pos01 (some p) t c = 0 := by
  rcases p with ⟨x,s⟩
  change t < x at h
  simp [pos01, not_le.mpr h, h.ne']

theorem pos01_after (p : Pt) (t : ℤ) (c : ℕ) (h : p.1 < t) :
    pos01 (some p) t c = if c = 0 then 1 else 0 := by
  rcases p with ⟨x,s⟩
  change x < t at h
  simp [pos01, h.le, h.ne]

theorem view01_empty_pos (t : ℤ) (c : ℕ) :
    view g01 (fun a ↦ (pos01 a t c : ℝ)) none = if c = 0 then 1 else 0 := by
  simp [view, pos01]

end EdenForty

#print axioms EdenForty.pos01_shift
#print axioms EdenForty.view01_empty_pos
