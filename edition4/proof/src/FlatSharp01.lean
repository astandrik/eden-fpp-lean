import Planes01

/-! The actual input table has an excess-square drift of at most 9/5 in
every state, including all free translations. No cancellation of marks or
uncharged initial step is used here. -/
noncomputable section
namespace EdenForty
open Mixture Real MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 15000

def sharpSq01 (x : ℤ) (r : Row01) : Prop :=
  5 * excess01 r ≤ (5 * max (x-4) 0 ^ 2 + 9) * den01

theorem central_sharp01 (j : Fin 24) (s : Fin 4) :
    sharpSq01 ((j.val : ℤ)-11) (center01 ((j.val : ℤ)-11) s) := by
  unfold sharpSq01
  revert j s
  decide +kernel

theorem free_sharp01 (s : Fin 4) :
    5 * square01 (free01 s) ≤ 9 * (den01 : ℤ) := by
  revert s
  decide +kernel

theorem table_sharp01 (a : Atm) : sharpSq01 (source01 a) (table01 a) := by
  have empty : sharpSq01 (-2) blank01 := by
    unfold sharpSq01
    decide +kernel
  rcases a with _ | ⟨x,s⟩
  · exact empty
  change sharpSq01 x (table01 (some (x,s)))
  rw [table01]
  split
  · unfold sharpSq01 at empty ⊢
    rw [max_eq_right (show x-4 ≤ 0 by omega)]
    rw [max_eq_right (show (-2 : ℤ)-4 ≤ 0 by decide)] at empty
    exact empty
  split
  · let j : Fin 24 := ⟨(x+11).toNat, by omega⟩
    have hj : (j.val : ℤ)-11 = x := by dsimp [j]; omega
    simpa only [hj] using central_sharp01 j s
  obtain ⟨m,h,_⟩ := free01_checked s
  have up := excess01_shift_le x (free01 s)
  rw [m, h, mul_zero, add_zero] at up
  unfold sharpSq01
  rw [max_eq_left (show 0 ≤ x-4 by omega)]
  linarith only [up,free_sharp01 s]

theorem one_flat_sharp01 (a : Atm) : act (g01 0 a) sq ≤ sq a + 9/5 := by
  apply le_of_mul_le_mul_right _ den01_real_pos
  rw [g01, raw01_zero, act_sq01, sq_source01]
  have le : (5:ℝ) * ↑(excess01 (table01 a)) ≤
      (5 * ↑(max (source01 a - 4) 0 ^ 2 : ℤ) + 9) * (den01 : ℝ) := by
    have e := table_sharp01 a
    unfold sharpSq01 at e
    exact_mod_cast e
  linarith only [le]

theorem flat_sq_sharp01 (n : ℕ) :
    ev g01 (List.replicate n 0) sq ≤ (9/5) * (n : ℝ) := by
  induction n with
  | zero => norm_num [ev, sq, ht]
  | succ n ih =>
    have h := ev_mono growth01 (List.replicate n 0)
      (f := fun a ↦ act (g01 0 a) sq) (g := fun a ↦ sq a + 9/5) one_flat_sharp01
    rw [ev_add, ev_const growth01] at h
    rw [List.replicate_succ, ev, Nat.cast_succ]
    linarith only [h, ih]

theorem initial_sharp01 :
    price g01 (List.replicate 8589934593 0) ≤ 124352 := by
  have t (a : Atm) : 248692 * (ht a - 4) ≤ sq a + 124346 ^ 2 := by
    unfold sq
    have hm := le_max_left (ht a - 4) 0
    linarith only [hm, sq_nonneg (max (ht a - 4) 0 - 124346)]
  have h := ev_mono growth01 (List.replicate 8589934593 0)
    (f := fun a ↦ 248692 * (ht a - 4)) (g := fun a ↦ sq a + 124346 ^ 2) t
  have r := flat_sq_sharp01 8589934593
  rw [ev_mul, ev_sub, ev_const growth01, ev_add, ev_const growth01] at h
  rw [Nat.cast_ofNat] at r
  unfold price
  linarith only [h, r]

theorem sharp_lower_of_planes01 (verified : ∀ d : Fin 17, Passed01 d.val) :
    (400150651079 : ℝ)/10^12 < EdenAxis.mu := by
  have checks := local40 (grid40_of_passed01 verified)
  have h := lower01 (L := 4294967296) (s := 1/5950) (B := 124352)
    (by decide +kernel) (by norm_num) (by norm_num) initial_sharp01 glue01 checks
  rw [Nat.cast_ofNat] at h
  have lo : 1 / 5950 - (1 / 5950 : ℝ)^2 / 2 ≤ log (1 + 1/5950) := by
    refine le_trans ?_ (EdenFitted.Rate.log_lb (x := 1/5950) (by norm_num))
    norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ]
  have up : log (8 * (4294967296 : ℝ)) ≤ 35 * 693147181/10^9 := by
    rw [show 8 * (4294967296 : ℝ) = 2^35 by norm_num, log_pow]
    norm_num
    linarith only [Real.log_two_lt_d9]
  refine lt_of_lt_of_le ?_ h
  refine lt_of_lt_of_le ?_ (div_le_div_of_nonneg_right
    (sub_le_sub (mul_le_mul_of_nonneg_right lo ?_) up) (by norm_num))
  all_goals norm_num

end EdenForty
#check EdenForty.sharp_lower_of_planes01
#print axioms EdenForty.central_sharp01
#print axioms EdenForty.free_sharp01
#print axioms EdenForty.table_sharp01
#print axioms EdenForty.initial_sharp01
#print axioms EdenForty.sharp_lower_of_planes01
