import BalGrid01
import JoinTail01

/-! The G01 rule preserves affine dependence on the two signed labels. -/
noncomputable section
namespace EdenForty
open Finset
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

namespace Label

def piece (f : Atm → ℝ) (r : Row01) (x : ℤ) : ℝ :=
  (score01 r (coeff x 0) : ℝ) * f (some (x,0)) +
  (score01 r (coeff x 1) : ℝ) * f (some (x,1)) +
  (score01 r (coeff x 2) : ℝ) * f (some (x,2))

abbrev Inside (r : Row01) : Prop := ∀ p ∈ r, -9 ≤ p.2.1 ∧ p.2.1 ≤ 21

theorem single (f : Atm → ℝ) (h : Bal01 f) (p : ℕ × Pt)
    (hp : -9 ≤ p.2.1 ∧ p.2.1 ≤ 21) :
    (∑ x ∈ Icc (-9) 21, piece f [p] x) = (p.1 : ℝ) * f (some p.2) := by
  rw [sum_eq_single_of_mem p.2.1 (mem_Icc.mpr hp)]
  · rcases p with ⟨w,t,s⟩
    have h3 : f (some (t,3)) = f (some (t,0)) + f (some (t,1)) - f (some (t,2)) := by
      linarith only [h t]
    have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by omega
    rcases hs with rfl | rfl | rfl | rfl
    all_goals norm_num [piece, score01, coeff, h3] <;> ring
  · intro x _ hx
    simp [piece, score01, coeff, Ne.symm hx]

theorem eval (f : Atm → ℝ) (h : Bal01 f) (r : Row01) (hs : Inside r) :
    act (weights01 r) f * den01 = ∑ x ∈ Icc (-9) 21, piece f r x := by
  induction r with
  | nil => simp [act, weights01, piece, score01]
  | cons p r ih =>
    have hp := hs p (List.mem_cons_self ..)
    have hr : Inside r := fun q hq ↦ hs q (List.mem_cons_of_mem _ hq)
    have eq (x : ℤ) : piece f (p :: r) x = piece f [p] x + piece f r x := by
      simp only [piece, score01, Int.cast_add, Int.cast_zero]
      ring
    rw [sum_congr rfl (fun x _ ↦ eq x), sum_add_distrib, ← ih hr, single f h p hp]
    simp only [weights01, act, List.map_cons, List.sum_cons]
    rw [add_mul, div_mul_eq_mul_div, div_mul_cancel₀ _ den01_real_pos.ne']

theorem price (r : Fin 4 → Row01) (bal : Balanced r) (f : Atm → ℝ)
    (x : ℤ) (hx : x ∈ Icc (-9) 21) :
    piece f (r 0) x + piece f (r 1) x = piece f (r 2) x + piece f (r 3) x := by
  rw [mem_Icc] at hx
  let j : Fin 31 := ⟨(x+9).toNat, by omega⟩
  have e : (j.val : ℤ)-9 = x := by dsimp [j]; omega
  have v (k : Fin 3) (z : ℝ) := congrArg (fun n : ℤ ↦ (n : ℝ)*z) (bal j k)
  simp only [e, Int.cast_add, add_mul] at v
  unfold piece
  linarith only [v 0 (f (some (x,0))), v 1 (f (some (x,1))), v 2 (f (some (x,2)))]

theorem rows (f : Atm → ℝ) (h : Bal01 f) (r : Fin 4 → Row01)
    (bal : Balanced r) (hs : ∀ s, Inside (r s)) :
    act (weights01 (r 0)) f + act (weights01 (r 1)) f =
      act (weights01 (r 2)) f + act (weights01 (r 3)) f := by
  apply mul_right_cancel₀ den01_real_pos.ne'
  rw [add_mul, add_mul, eval f h _ (hs 0), eval f h _ (hs 1),
    eval f h _ (hs 2), eval f h _ (hs 3), ← sum_add_distrib, ← sum_add_distrib]
  exact sum_congr rfl (price r bal f)

theorem table (f : Atm → ℝ) (h : Bal01 f) (x : ℤ) :
    act (weights01 (table01 (some (x,0)))) f + act (weights01 (table01 (some (x,1)))) f =
    act (weights01 (table01 (some (x,2)))) f + act (weights01 (table01 (some (x,3)))) f := by
  by_cases lo : x < -11
  · simp only [table01, if_pos lo]
  by_cases hi : x ≤ 12
  · simp only [table01, if_neg lo, if_pos hi]
    let i : Fin 24 := ⟨(x+11).toNat, by omega⟩
    have e : (i.val : ℤ)-11 = x := by dsimp [i]; omega
    have hs (s : Fin 4) : Inside (center01 ((i.val : ℤ)-11) s) := by
      intro p hp
      have q := Join.center_span i s p hp
      omega
    simpa only [e] using rows f h _ (center_balanced i) hs
  · simp only [table01, if_neg lo, if_neg hi, act_shiftRow01]
    refine rows _ (bal01_shift f h x) _ free_balanced ?_
    intro s p hp
    have q := Join.free_span s p hp
    omega

end Label

theorem bal01_g (f : Atm → ℝ) (h : Bal01 f) (i : ℤ) :
    Bal01 (fun a ↦ act (g01 i a) f) := by
  intro t
  have eq (s : Fin 4) : shiftAtm01 (-i) (some (t,s)) = some (t-i,s) := by
    simp [shiftAtm01, sub_eq_add_neg, add_comm]
  simp only [g01, raw01, eq, act_shiftRow01]
  exact Label.table _ (bal01_shift f h i) (t-i)

end EdenForty
#check EdenForty.bal01_join
#check EdenForty.bal01_g
#print axioms EdenForty.bal01_join
#print axioms EdenForty.bal01_g
