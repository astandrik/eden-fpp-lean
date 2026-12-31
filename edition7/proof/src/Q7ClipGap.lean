import Q7ClipStable
import Q7ClipShift

/-! Exact stabilization of both central rows, the complete contact and the
mixed allowance. At displacement 17 the mask-changing low insertions have
already moved into the free part of the high calculation. -/
noncomputable section
namespace EdenQuad.Clip
open Paid Finset
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 20000

def sweep (i k j : Row) (a b : Atm) : ℝ :=
  act (G j b) (fun t ↦ inc G join01 i k a t)

def reduced (i j : Row) (a b : Atm) : ℝ :=
  2 * sweep i (east i) j a b + act (G j b) (s01 i a) -
    act (G j b) (fun t ↦ act (G i t) (j01 a)) +
    4 * vertical i j (fun k ↦ sweep i k j a b)

theorem act_sum (w : Weights) (u : Finset ℤ) (f : ℤ → Atm → ℝ) :
    act w (fun a ↦ ∑ k ∈ u, f k a) = ∑ k ∈ u, act w (f k) := by
  induction u using Finset.induction_on with
  | empty =>
    simp only [sum_empty]
    simpa only [zero_mul] using act_mul w 0 (fun _ ↦ 1)
  | insert k s hk ih => simp only [sum_insert hk,act_add,ih]

theorem average_sweep (i j : Row) (a b : Atm) :
    act (G j b) (fun t ↦ vertical i j (fun k ↦ inc G join01 i k a t)) =
      vertical i j (fun k ↦ sweep i k j a b) := by
  unfold vertical sweep
  rw [act_add,act_add,act_mul,act_mul]
  congr 2
  rw [act_sum _ _ (fun x t ↦ if j.owns x then inc G join01 i (rise i x) a t else 0)]
  refine sum_congr rfl ?_
  intro x _
  by_cases h : j.owns x
  · simp only [if_pos h]
  · simp only [if_neg h,act_const growth]

theorem part_reduced (i j : Row) (a b : Atm) :
    part G join01 edge01 i j a b =
      reduced i j a b - act (G j b) (fun t ↦ act (G i a) (j01 t)) := by
  unfold part reduced edge01
  simp only [act_add,act_mul,act_sub,average_sweep]
  unfold sweep
  ring

theorem contact_reduced (i j : Row) (a b : Atm) :
    contact G join01 edge01 i j a b = reduced i j a b + reduced j i b a := by
  have h : act (G j b) (fun t ↦ act (G i a) (j01 t)) =
      -act (G i a) (fun t ↦ act (G j b) (j01 t)) := by
    rw [act_flip]
    have z (x : Atm) : (fun t ↦ j01 t x) = fun t ↦ -1 * j01 x t := by
      funext t
      rw [j01_skew x t,neg_one_mul]
    simp only [z,act_mul]
    ring
  rw [contact,part_reduced,part_reduced,h]
  ring

variable {i k j : Row}

theorem sweep_low (hi : i.h ≤ -15) (hk : k.h ≤ -15) (hj : j.h = 0)
    (m : Row) (a b : Atm) : sweep i m j a b = sweep k m j a b := by
  unfold sweep inc
  rw [act_sub,act_sub,high_then_low i k j hi hk hj b (join01 a)]

theorem sweep_vanish (hi : i.h ≤ -15) (hk : k.h ≤ -15) (hj : j.h = 0)
    (a b : Atm) : sweep i k j a b = 0 := by
  unfold sweep inc
  rw [act_sub,high_then_low i k j hi hk hj b (join01 a),sub_self]

theorem allowance_stable (W : Two) (hi : i.h ≤ -16) (hk : k.h ≤ -16) (hj : j.h = 0)
    (l r : Option Row) (a b : Atm) :
    allowance G W i j l r a b = allowance G W k j l r a b := by
  have one (x : Atm) := high_then_low i k j (by omega) (by omega) hj x (W a)
  have two (x : Atm) := low_then_high i k j hi hk hj x (W b)
  unfold allowance triple
  simp_rw [one,two]

end EdenQuad.Clip
#print axioms EdenQuad.Clip.contact_reduced
#print axioms EdenQuad.Clip.allowance_stable
