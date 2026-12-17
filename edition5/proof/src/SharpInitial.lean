import Bounds01

/-! A bounded correction depending on the mark improves the second moment
of the G01 message at a flat wall. All inequalities use integer row weights. -/
noncomputable section
namespace EdenForty
open Mixture
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 15000

namespace V5Moment

def mark (s : Fin 4) : ℤ :=
  if s.val = 0 then 17 else if s.val = 1 then -17 else if s.val = 2 then -995 else 995

def charge : Atm → ℤ
  | none => 0
  | some p => mark p.2

def output (r : Row01) : ℤ := score01 r fun p ↦ mark p.2

abbrev Test (x c : ℤ) (r : Row01) : Prop :=
  10000 * excess01 r + output r ≤ (10000 * max (x-4) 0 ^ 2 + c + 16980) * den01

theorem central (j : Fin 24) (s : Fin 4) :
    Test ((j.val : ℤ)-11) (mark s) (center01 ((j.val : ℤ)-11) s) := by
  revert j s
  decide +kernel

theorem free (s : Fin 4) :
    output (free01 s) = 0 ∧
    10000 * square01 (free01 s) ≤ (mark s + 16980) * (den01 : ℤ) := by
  revert s
  decide +kernel

theorem output_shift (x : ℤ) (r : Row01) : output (shiftRow01 x r) = output r := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    simp only [output, shiftRow01, List.map_cons, score01] at ih ⊢
    rw [ih]

theorem table (a : Atm) : Test (source01 a) (charge a) (table01 a) := by
  rcases a with _ | ⟨x,s⟩
  · exact (show Test (-2) 0 blank01 by decide +kernel)
  change Test x (mark s) (table01 (some (x,s)))
  rw [table01]
  split
  · have low : ∀ t : Fin 4, Test (-2) (mark t) blank01 := by decide +kernel
    have h := low s
    unfold Test at h ⊢
    rw [max_eq_right (show x-4 ≤ 0 by omega)]
    rw [max_eq_right (show (-2 : ℤ)-4 ≤ 0 by decide)] at h
    exact h
  split
  · let j : Fin 24 := ⟨(x+11).toNat, by omega⟩
    have hj : (j.val : ℤ)-11 = x := by dsimp [j]; omega
    simpa only [hj] using central j s
  obtain ⟨m,h,_⟩ := free01_checked s
  have up := excess01_shift_le x (free01 s)
  rw [m, h, mul_zero, add_zero] at up
  unfold Test
  rw [output_shift, (free s).1, add_zero, max_eq_left (show 0 ≤ x-4 by omega)]
  linarith only [up, (free s).2]

def corrected (a : Atm) : ℝ := 10000 * sq a + (charge a : ℝ)

theorem act_charge (r : Row01) :
    act (weights01 r) (fun a ↦ (charge a : ℝ)) * den01 = (output r : ℝ) :=
  act_weights01 r (fun p ↦ mark p.2) _ (by intro p; rfl)

theorem step (a : Atm) : act (g01 0 a) corrected ≤ corrected a + 16980 := by
  apply le_of_mul_le_mul_right _ den01_real_pos
  unfold corrected
  rw [g01, raw01_zero, act_add, act_mul, add_mul, mul_assoc, act_sq01, act_charge,
    sq_source01]
  have h := table a
  unfold Test at h
  exact_mod_cast h

theorem flat (n : ℕ) :
    ev g01 (List.replicate n 0) corrected ≤ 16980 * (n : ℝ) := by
  induction n with
  | zero => norm_num [ev, corrected, sq, ht, charge]
  | succ n ih =>
    have h := ev_mono growth01 (List.replicate n 0)
      (f := fun a ↦ act (g01 0 a) corrected) (g := fun a ↦ corrected a + 16980) step
    rw [ev_add, ev_const growth01] at h
    rw [List.replicate_succ, ev, Nat.cast_succ]
    linarith only [h, ih]

theorem uncharge (a : Atm) : 10000 * sq a ≤ corrected a + 995 := by
  have lower : (-995 : ℤ) ≤ charge a := by
    rcases a with _ | ⟨x,s⟩
    · decide
    · exact (show ∀ t : Fin 4, (-995 : ℤ) ≤ mark t by decide +kernel) s
  have hr : (-995 : ℝ) ≤ (charge a : ℝ) := by exact_mod_cast lower
  unfold corrected
  linarith only [hr]

theorem flat_sq (n : ℕ) :
    ev g01 (List.replicate n 0) sq ≤ (16980 * (n : ℝ) + 995) / 10000 := by
  have h := ev_mono growth01 (List.replicate n 0)
    (f := fun a ↦ 10000 * sq a) (g := fun a ↦ corrected a + 995) uncharge
  rw [ev_mul, ev_add, ev_const growth01] at h
  linarith only [h, flat n]

end V5Moment

theorem v5_initial :
    price g01 (List.replicate 196000000001 0) ≤ 576902 := by
  have t (a : Atm) : 1153988 * (ht a - 4) ≤ sq a + 576994 ^ 2 := by
    unfold sq
    have hm := le_max_left (ht a - 4) 0
    linarith only [hm, sq_nonneg (max (ht a - 4) 0 - 576994)]
  have h := ev_mono growth01 (List.replicate 196000000001 0)
    (f := fun a ↦ 1153988 * (ht a - 4)) (g := fun a ↦ sq a + 576994 ^ 2) t
  have r := V5Moment.flat_sq 196000000001
  rw [ev_mul, ev_sub, ev_const growth01, ev_add, ev_const growth01] at h
  rw [Nat.cast_ofNat] at r
  unfold price
  linarith only [h, r]

end EdenForty

#check EdenForty.v5_initial
#print axioms EdenForty.V5Moment.central
#print axioms EdenForty.V5Moment.free
#print axioms EdenForty.V5Moment.table
#print axioms EdenForty.V5Moment.step
#print axioms EdenForty.V5Moment.flat_sq
#print axioms EdenForty.v5_initial
