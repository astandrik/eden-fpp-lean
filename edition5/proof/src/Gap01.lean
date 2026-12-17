import Current01
import Inc01
import CurrentTails01
import Stable01

/-! The threshold 16 does not grow with the range of the current.
Cancel the two middle flows before comparing the two gaps. -/
noncomputable section
namespace EdenForty
open Mixture Finset
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 16000

theorem act01_sub (w : Weights) (f g : Atm → ℝ) :
    act w (fun a ↦ f a - g a) = act w f - act w g := by
  have e : (fun a ↦ f a - g a) = fun a ↦ f a + (-1) * g a := by
    funext a
    ring
  rw [e, act_add, act_mul]
  ring

theorem act01_sum (w : Weights) (u : Finset ℤ) (f : ℤ → Atm → ℝ) :
    act w (fun a ↦ ∑ k ∈ u, f k a) = ∑ k ∈ u, act w (f k) := by
  induction u using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    simpa only [zero_mul] using act_mul w 0 (fun _ ↦ 1)
  | insert k s hk ih =>
    simp only [sum_insert hk, act_add, ih]

theorem act01_flip (w q : Weights) (f : Two) :
    act w (fun a ↦ act q (f a)) = act q (fun b ↦ act w (fun a ↦ f a b)) := by
  induction w with
  | nil => simp [act]
  | cons p w ih =>
    have cons (h : Atm → ℝ) :
        act (p::w) h = p.1 * h (some p.2) + act w h := by simp [act]
    simp only [cons, act_add, act_mul, ih]

def sweep01 (i k j : ℤ) (a b : Atm) : ℝ :=
  act (g01 j b) (fun t ↦ inc g01 join01 i k a t)

def reduced01 (i j : ℤ) (a b : Atm) : ℝ :=
  2 * sweep01 i (i+1) j a b + act (g01 j b) (s01 i a) -
    act (g01 j b) (fun t ↦ act (g01 i t) (j01 a)) +
    4 * ∑ k ∈ Ioc i j, sweep01 i k j a b

theorem part01_reduced (i j : ℤ) (a b : Atm) :
    part g01 join01 edge01 i j a b =
      reduced01 i j a b - act (g01 j b) (fun t ↦ act (g01 i a) (j01 t)) := by
  unfold part reduced01 sweep01 edge01
  simp only [act_add, act_mul, act01_sub, act01_sum]
  ring

theorem contact01_reduced (i j : ℤ) (a b : Atm) :
    contact g01 join01 edge01 i j a b = reduced01 i j a b + reduced01 j i b a := by
  have h : act (g01 j b) (fun t ↦ act (g01 i a) (j01 t)) =
      -act (g01 i a) (fun t ↦ act (g01 j b) (j01 t)) := by
    rw [act01_flip]
    have z (x : Atm) : (fun t ↦ j01 t x) = fun t ↦ -1 * j01 x t := by
      funext t
      rw [j01_skew x t, neg_one_mul]
    simp only [z, act_mul]
    ring
  rw [contact, part01_reduced, part01_reduced, h]
  ring

theorem sweep01_low (i k : ℤ) (hi : i ≤ -15) (a b : Atm) :
    sweep01 i k 0 a b = sweep01 (-16) k 0 a b := by
  unfold sweep01 inc
  rw [act01_sub, act01_sub, g01_right_stable i hi b (join01 a)]

theorem sweep01_vanish (i k : ℤ) (hi : i ≤ -15) (hk : k ≤ -15) (a b : Atm) :
    sweep01 i k 0 a b = 0 := by
  unfold sweep01 inc
  rw [act01_sub, g01_right_stable i hi b (join01 a), g01_right_stable k hk b (join01 a)]
  exact sub_self _

theorem vertical01_low (i : ℤ) (hi : i ≤ -16) (a b : Atm) :
    ∑ k ∈ Ioc i 0, sweep01 i k 0 a b =
      ∑ k ∈ Ioc (-16) 0, sweep01 (-16) k 0 a b := by
  have he : Ioc (-16) 0 ⊆ Ioc i (0:ℤ) := by
    intro k hk
    simp only [mem_Ioc] at *
    omega
  rw [← sum_subset he (f := fun k ↦ sweep01 i k 0 a b) (by
    intro k hk hn
    simp only [mem_Ioc] at hk hn
    exact sweep01_vanish i k (by omega) (by omega) a b)]
  exact sum_congr rfl fun k _ ↦ sweep01_low i k (by omega) a b

theorem skew01_low (i : ℤ) (hi : i ≤ -16) (a b : Atm) :
    act (g01 0 b) (s01 i a) = 0 := by
  rw [← act_const growth01 0 b 0]
  unfold act
  apply congrArg List.sum
  apply List.map_congr_left
  rintro ⟨w, x, t⟩ h
  have := g01_zero_floor _ _ h
  change -2 ≤ x at this
  change w * s01 i a (some (x,t)) = w * 0
  rw [s01_high_right i x t a (by omega)]

theorem reduced01_low (i : ℤ) (hi : i ≤ -16) (a b : Atm) :
    reduced01 i 0 a b = reduced01 (-16) 0 a b := by
  unfold reduced01
  rw [vertical01_low i hi, g01_right_stable i (by omega), skew01_low i hi,
    skew01_low (-16) le_rfl, sweep01_vanish i (i+1) (by omega) (by omega),
    sweep01_vanish (-16) (-16+1) (by omega) (by omega)]

theorem reduced01_high (i : ℤ) (hi : i ≤ -16) (a b : Atm) :
    reduced01 0 i b a = reduced01 0 (-16) b a := by
  have move : sweep01 0 1 i b a = sweep01 0 1 (-16) b a := by
    apply act_g01_low i hi
    rintro ⟨x,t⟩ hx
    exact inc01_low_right 0 1 x t b (by decide) hx
  have skew : act (g01 i a) (s01 0 b) = act (g01 (-16) a) (s01 0 b) := by
    apply act_g01_low i hi
    rintro ⟨x,t⟩ hx
    exact s01_low_right 0 x t b hx
  have empty : Ioc (0:ℤ) i = ∅ := by
    ext k
    simp only [mem_Ioc, notMem_empty, iff_false]
    omega
  unfold reduced01
  rw [show (0:ℤ)+1 = 1 by norm_num, move, skew, g01_left_stable i hi, empty,
    show Ioc (0:ℤ) (-16) = ∅ by decide +kernel, sum_empty, sum_empty]

theorem contact01_gap (i : ℤ) (hi : i ≤ -16) (a b : Atm) :
    contact g01 join01 edge01 i 0 a b = contact g01 join01 edge01 (-16) 0 a b := by
  rw [contact01_reduced, contact01_reduced, reduced01_low i hi, reduced01_high i hi]

end EdenForty
#print axioms EdenForty.contact01_gap
