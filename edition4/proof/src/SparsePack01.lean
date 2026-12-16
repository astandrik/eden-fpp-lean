import RowIdentity01

/-! A sparse integer linear form on atoms. Combining equal keys works for arbitrary input order. -/
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

abbrev Term := Pt × ℤ
abbrev Terms := List Term

def total : Terms → Form
  | [] => fun _ ↦ 0
  | p :: ps => fun f ↦ p.2 * f (some p.1) + total ps f

theorem total_linear (ps : Terms) : Linear (total ps) := by
  induction ps with
  | nil => constructor <;> intros <;> simp [total]
  | cons p ps ih =>
    constructor
    · intro f g
      simp only [total, ih.add]
      ring
    · intro c f
      simp only [total, ih.mul]
      ring

def key (p : Pt) : ℤ := 4 * p.1 + p.2.val

def meldHead (p : Term) (ps : Terms) (rest : Terms → Terms) : Terms → Terms
  | [] => p :: ps
  | q :: qs =>
    if p.1 = q.1 then (p.1, p.2+q.2) :: rest qs
    else if key p.1 < key q.1 then p :: rest (q :: qs)
    else q :: meldHead p ps rest qs

def meld : Terms → Terms → Terms
  | [] => id
  | p :: ps => meldHead p ps (meld ps)

theorem meld_eq (xs ys : Terms) (f : Signal) :
    total (meld xs ys) f = total xs f + total ys f := by
  induction xs generalizing ys with
  | nil => simp [meld, total]
  | cons p ps ih =>
    rw [meld]
    induction ys with
    | nil => simp [meldHead, total]
    | cons q qs iq =>
      rw [meldHead]
      split
      · rename_i e
        simp only [total, ih, e]
        ring
      · split
        · simp only [total, ih]
          ring
        · simp only [total, iq]
          ring

def scaleTerms (c : ℤ) : Terms → Terms
  | [] => []
  | p :: ps => (p.1, c*p.2) :: scaleTerms c ps

theorem scale_eq (c : ℤ) (xs : Terms) (f : Signal) :
    total (scaleTerms c xs) f = c * total xs f := by
  induction xs with
  | nil => simp [scaleTerms, total]
  | cons p ps ih =>
    simp only [scaleTerms, total, ih]
    ring

def weighted (c : ℤ) : Row01 → Terms
  | [] => []
  | p :: ps => (p.2, c*p.1) :: weighted c ps

theorem weighted_eq (c : ℤ) (r : Row01) (f : Signal) :
    total (weighted c r) f = c * row r f := by
  induction r with
  | nil => simp [weighted, total, row, score01]
  | cons p ps ih =>
    simp only [weighted, total, row, score01] at ih ⊢
    rw [ih]
    ring

def spread (i : ℤ) : Terms → Terms
  | [] => []
  | p :: ps => meld (weighted p.2 (raw01 i (some p.1))) (spread i ps)

theorem spread_eq (i : ℤ) (xs : Terms) (f : Signal) :
    total (spread i xs) f = push (total xs) i f := by
  unfold push
  induction xs with
  | nil => rfl
  | cons p ps ih =>
    rw [spread, meld_eq, weighted_eq, ih]
    rfl

end EdenForty.Packed
#print axioms EdenForty.Packed.spread_eq
