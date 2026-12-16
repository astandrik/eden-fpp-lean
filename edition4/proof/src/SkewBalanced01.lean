import CurrentTails01
import BalCore01

/-! The freely selected tables preserve the linear relation between signed axes. -/
noncomputable section
namespace EdenForty
open Finset
set_option autoImplicit false
set_option maxHeartbeats 30000000
set_option maxRecDepth 20000

def sEntry01 (x y : ℕ) : ℤ :=
  if 101 ≤ x ∨ 101 ≤ y then 0
  else if x < y then (s01Grid.getD x []).getD (y-x-1) 0
  else if y < x then -((s01Grid.getD y []).getD (x-y-1) 0)
  else 0

theorem sEntry01_sum :
    ∀ (i : Fin 102) (t : Fin 25),
      sEntry01 i.val (1+4*t.val) + sEntry01 i.val (2+4*t.val) =
      sEntry01 i.val (3+4*t.val) + sEntry01 i.val (4+4*t.val) := by
  decide +kernel

theorem sIndex01_le (i : ℤ) (a : Atm) : slot01 i a < 102 := by
  rcases a with _ | ⟨x,t⟩
  · exact Nat.zero_lt_succ _
  simp only [slot01]
  split_ifs <;> omega

theorem bal01_s (i : ℤ) (a : Atm) : Bal01 (s01 i a) := by
  intro x
  by_cases hl : x ≤ i-12
  · simp only [s01_low_right i x _ a hl]
  by_cases hh : i+13 < x
  · simp only [s01_high_right i x _ a hh]
  let t : Fin 25 := ⟨(x-i+11).toNat,by omega⟩
  let m : Fin 102 := ⟨slot01 i a,sIndex01_le i a⟩
  have atx (j : Fin 4) : s01 i a (some (x,j)) =
      (sEntry01 m.val (1+4*t.val+j.val) : ℝ) / 10^78 := by
    change (sEntry01 (slot01 i a) (slot01 i (some (x,j))) : ℝ) / 10^78 = _
    rw [slot01, if_neg (show ¬ x-i < -11 by omega),
      if_neg (show ¬ 13 < x-i by omega)]
  have h : (sEntry01 m.val (1+4*t.val) : ℝ) + sEntry01 m.val (2+4*t.val) =
      sEntry01 m.val (3+4*t.val) + (sEntry01 m.val (4+4*t.val) : ℝ) := by
    exact_mod_cast sEntry01_sum m t
  simp only [atx, ← add_div]
  congr 1
  norm_num
  rw [show 1+4*t.val+1 = 2+4*t.val by omega, show 1+4*t.val+2 = 3+4*t.val by omega,
    show 1+4*t.val+3 = 4+4*t.val by omega]
  exact h

theorem jEntry01_sum :
    ∀ (i : Fin 117) (s : Fin 4),
      let f (t : Fin 4) := fluxInt01 (some (0,s)) (some ((i.val:ℤ)-58,t))
      f 0 + f 1 = f 2 + f 3 := by
  decide +kernel

theorem bal01_j (a : Atm) : Bal01 (j01 a) := by
  intro y
  rcases a with _ | ⟨x,s⟩
  · rfl
  by_cases hl : y ≤ x-59
  · simp only [j01_far_neg x y s _ hl]
  by_cases hh : x ≤ y-59
  · simp only [j01_far x y s _ hh]
  let i : Fin 117 := ⟨(y-x+58).toNat,by omega⟩
  have e : (i.val:ℤ)-58 = y-x := by unfold i; dsimp; omega
  have atx (t : Fin 4) : fluxInt01 (some (x,s)) (some (y,t)) =
      fluxInt01 (some (0,s)) (some ((i.val:ℤ)-58,t)) := by
    rw [e]
    simp only [fluxInt01, sub_lt_zero, sub_zero, zero_sub, neg_sub]
  simp only [j01, atx, ← add_div, ← Int.cast_add]
  rw [show fluxInt01 (some (0,s)) (some ((i.val:ℤ)-58,0)) +
      fluxInt01 (some (0,s)) (some ((i.val:ℤ)-58,1)) =
      fluxInt01 (some (0,s)) (some ((i.val:ℤ)-58,2)) +
      fluxInt01 (some (0,s)) (some ((i.val:ℤ)-58,3)) from jEntry01_sum i s]

end EdenForty
#print axioms EdenForty.bal01_s
#print axioms EdenForty.bal01_j
