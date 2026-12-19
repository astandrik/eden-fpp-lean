import TriClipStable
import TriClipShift

/-! Exact stabilization of both central rows, the complete contact and the
mixed allowance. At displacement 17 the mask-changing low insertions have
already moved into the free part of the high calculation. -/
noncomputable section
namespace EdenTri.Clip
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

theorem skew_low (hi : i.h ≤ -17) (hj : j.h = 0) (a b : Atm) :
    act (G j b) (s01 i a) = 0 := by
  rw [← act_const growth j b 0]
  unfold act
  apply congrArg List.sum
  apply List.map_congr_left
  intro p hp
  have q := min_level j b p hp
  exact congrArg (p.1 * ·) (s_high_right i p.2.1 p.2.2 a (by omega))

theorem low_vertical (hi : i.h ≤ -17) (hj : j.h = 0) (a b : Atm) :
    vertical i j (fun k ↦ sweep i k j a b) =
      ∑ x ∈ Ioc (-15 : ℤ) 0, if j.owns x then sweep ⟨-17,0⟩ ⟨x,2⟩ j a b else 0 := by
  have no1 : frontPay i j = 0 := if_pos (Or.inr (by omega))
  have no2 : backPay i j = 0 := if_neg (by omega)
  rw [vertical,no1,no2,zero_mul,zero_mul,add_zero,add_zero,hj]
  have inc : Ioc (-15:ℤ) 0 ⊆ Ioc i.h 0 := by
    intro x hx
    rw [mem_Ioc] at *
    omega
  rw [← sum_subset inc (f := fun x ↦ if j.owns x then sweep i (rise i x) j a b else 0) (by
    intro x hx hn
    simp only [mem_Ioc] at hx hn
    split
    · exact sweep_vanish (by omega) (by simp only [rise]; omega) hj a b
    · rfl)]
  apply sum_congr rfl
  intro x hx
  rw [mem_Ioc] at hx
  have eq : rise i x = ⟨x,2⟩ := by
    rw [rise,if_neg (by omega),if_neg (by omega)]
  rw [eq,sweep_low (k:=⟨-17,0⟩) (by omega : i.h ≤ -15) (by decide) hj]

theorem reduced_low (hi : i.h ≤ -17) (hk : k.h ≤ -17) (hj : j.h = 0) (a b : Atm) :
    reduced i j a b = reduced k j a b := by
  unfold reduced
  rw [low_vertical hi hj,low_vertical hk hj,
      high_then_low i k j (by omega) (by omega) hj b (j01 a),
      skew_low hi hj,skew_low hk hj,
      sweep_vanish (by omega : i.h ≤ -15) (by simp only [east]; omega) hj,
      sweep_vanish (by omega : k.h ≤ -15) (by simp only [east]; omega) hj]

theorem sweep_high (hi : i.h ≤ -17) (hk : k.h ≤ -17) (hj : j.h = 0) (m : Row)
    (hm : j.h ≤ m.h) (a b : Atm) : sweep j m i b a = sweep j m k b a := by
  unfold sweep
  apply low_action i k (by omega) (by omega) a _ (inc G join01 j m b none)
  rintro ⟨x,t⟩ hx
  exact inc_low_right j m x t b hm (by simp only at hx; omega)

theorem high_vertical (hi : i.h ≤ -17) (hk : k.h ≤ -17) (hj : j.h = 0) (a b : Atm) :
    vertical j i (fun m ↦ sweep j m i b a) = vertical j k (fun m ↦ sweep j m k b a) := by
  have front : frontPay j i = frontPay j k := by
    simp only [frontPay,show ¬ j.h ≤ i.h+1 by omega,show ¬ j.h ≤ k.h+1 by omega,
      show i.h+2 < j.h by omega,show k.h+2 < j.h by omega]
  have rear : backPay j i = backPay j k := by
    simp only [backPay,show i.h+2 < j.h by omega,show k.h+2 < j.h by omega]
  rw [vertical,vertical,Ioc_eq_empty (by omega : ¬ j.h < i.h),
    Ioc_eq_empty (by omega : ¬ j.h < k.h),sum_empty,sum_empty,front,rear,
    sweep_high hi hk hj ⟨j.h,0⟩ le_rfl,sweep_high hi hk hj ⟨j.h,1⟩ le_rfl]

theorem reduced_high (hi : i.h ≤ -17) (hk : k.h ≤ -17) (hj : j.h = 0) (a b : Atm) :
    reduced j i b a = reduced j k b a := by
  have skew : act (G i a) (s01 j b) = act (G k a) (s01 j b) := by
    apply low_action i k (by omega) (by omega) a _ (s01 j b none)
    rintro ⟨x,t⟩ hx
    exact s_low_right j x t b (by simp only at hx; omega)
  unfold reduced
  rw [sweep_high hi hk hj (east j) (by simp [east]),skew,
      low_then_high i k j (by omega) (by omega) hj a (j01 b),
      high_vertical hi hk hj]

theorem contact_stable (hi : i.h ≤ -17) (hk : k.h ≤ -17) (hj : j.h = 0) (a b : Atm) :
    contact G join01 edge01 i j a b = contact G join01 edge01 k j a b := by
  rw [contact_reduced,contact_reduced,reduced_low hi hk hj,reduced_high hi hk hj]

theorem contact_gap (d : ℤ) (a b : ℕ) (hd : 17 ≤ d) :
    contact G join01 edge01 ⟨-d,a⟩ ⟨0,b⟩ = contact G join01 edge01 ⟨-17,a⟩ ⟨0,b⟩ :=
  funext fun u ↦ funext fun v ↦ contact_stable (by simp only; omega) le_rfl rfl u v

theorem pairValue_gap (d : ℤ) (m n : ℕ) (hd : 17 ≤ d) (l r : Option Row) (a b : Atm) :
    pairValue G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ l r a b =
    pairValue G join01 edge01 ⟨-17,m⟩ ⟨0,n⟩ l r a b := by
  rw [pairValue,pairValue,contact_gap d m n hd]

theorem allowance_stable (W : Two) (hi : i.h ≤ -16) (hk : k.h ≤ -16) (hj : j.h = 0)
    (l r : Option Row) (a b : Atm) :
    allowance G W i j l r a b = allowance G W k j l r a b := by
  have one (x : Atm) := high_then_low i k j (by omega) (by omega) hj x (W a)
  have two (x : Atm) := low_then_high i k j hi hk hj x (W b)
  unfold allowance triple
  simp_rw [one,two]

theorem allowance_gap (W : Two) (d : ℤ) (m n : ℕ) (hd : 17 ≤ d)
    (l r : Option Row) (a b : Atm) :
    allowance G W ⟨-d,m⟩ ⟨0,n⟩ l r a b =
    allowance G W ⟨-17,m⟩ ⟨0,n⟩ l r a b :=
  allowance_stable W (by simp only; omega) (by simp only; omega) rfl l r a b

end EdenTri.Clip
#print axioms EdenTri.Clip.contact_gap
#print axioms EdenTri.Clip.pairValue_gap
#print axioms EdenTri.Clip.allowance_gap
