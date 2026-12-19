import TriClipSixteen
import TriExternal

/-! The remaining three canonical tests at displacement 16 use a dense
low row. Every larger gap reduces to one of these with the same absolute
exteriors and a weakly smaller contact. -/
noncomputable section
namespace EdenTri.Clip
open Paid Finset
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000
variable {i k j : Row} {W : Two} {ε lam : ℝ}

theorem skew_low16 (hi : i.h ≤ -16) (hj : j.h = 0) (a b : Atm) :
    act (G j b) (s01 i a) = 0 := by
  rw [← act_const growth j b 0]
  unfold act
  apply congrArg List.sum
  apply List.map_congr_left
  intro p hp
  have q := min_level j b p hp
  exact congrArg (p.1 * ·) (s_high_right i p.2.1 p.2.2 a (by omega))

theorem sweep_high16 (hi : i.h ≤ -16) (hk : k.h ≤ -16) (hj : j.h = 0) (m : Row)
    (hm : j.h ≤ m.h) (a b : Atm) : sweep j m i b a = sweep j m k b a := by
  unfold sweep
  apply low_action i k (by omega) (by omega) a _ (inc G join01 j m b none)
  rintro ⟨x,t⟩ hx
  exact inc_low_right j m x t b hm (by simp only at hx; omega)

theorem high_vertical16 (hi : i.h ≤ -16) (hk : k.h ≤ -16) (hj : j.h = 0) (a b : Atm) :
    vertical j i (fun m ↦ sweep j m i b a) = vertical j k (fun m ↦ sweep j m k b a) := by
  have front : frontPay j i = frontPay j k := by
    simp only [frontPay,show ¬ j.h ≤ i.h+1 by omega,show ¬ j.h ≤ k.h+1 by omega,
      show i.h+2 < j.h by omega,show k.h+2 < j.h by omega]
  have rear : backPay j i = backPay j k := by
    simp only [backPay,show i.h+2 < j.h by omega,show k.h+2 < j.h by omega]
  rw [vertical,vertical,Ioc_eq_empty (by omega : ¬ j.h < i.h),
    Ioc_eq_empty (by omega : ¬ j.h < k.h),sum_empty,sum_empty,front,rear,
    sweep_high16 hi hk hj ⟨j.h,0⟩ le_rfl,sweep_high16 hi hk hj ⟨j.h,1⟩ le_rfl]

theorem reduced_high16 (hi : i.h ≤ -16) (hk : k.h ≤ -16) (hj : j.h = 0) (a b : Atm) :
    reduced j i b a = reduced j k b a := by
  have skew : act (G i a) (s01 j b) = act (G k a) (s01 j b) := by
    apply low_action i k (by omega) (by omega) a _ (s01 j b none)
    rintro ⟨x,t⟩ hx
    exact s_low_right j x t b (by simp only at hx; omega)
  unfold reduced
  rw [sweep_high16 hi hk hj (east j) (by simp [east]),skew,
      low_then_high i k j (by omega) (by omega) hj a (j01 b),
      high_vertical16 hi hk hj]

theorem sweep_compare (hj : j.h = 0) (k : Row) (a b : Atm) :
    sweep k ⟨-14,2⟩ j a b ≤ sweep k ⟨-14,1⟩ j a b := by
  unfold sweep
  apply act_mono_live _ (growth.positive j b)
  intro t ht _
  have p := min_level j b t ht
  have h := jump_change a t.2 (by omega)
  unfold inc at *
  linarith only [h]

theorem vertical16_trim (hi : i.h ≤ -16) (hj : j.h = 0) (a b : Atm) :
    vertical i j (fun k ↦ sweep i k j a b) =
      ∑ x ∈ Ioc (-15 : ℤ) 0, if j.owns x then sweep ⟨-16,0⟩ (rise i x) j a b else 0 := by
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
  intro x _
  rw [sweep_low (k:=⟨-16,0⟩) (by omega : i.h ≤ -15) (by decide) hj]

theorem lower_vertical16 (hi : i.h ≤ -16) (hj : j.h = 0) (a b : Atm) :
    vertical i j (fun k ↦ sweep i k j a b) ≤
    vertical ⟨-16,0⟩ j (fun k ↦ sweep ⟨-16,0⟩ k j a b) := by
  rw [vertical16_trim hi hj,vertical16_trim (i:=⟨-16,0⟩) le_rfl hj]
  apply sum_le_sum
  intro x hx
  have low := (mem_Ioc.mp hx).1
  split
  · by_cases bad : x = -14 ∧ i.h < -16
    · obtain ⟨e,lt⟩ := bad
      subst x
      rw [rise,rise,if_neg (by omega),if_neg (by omega),if_neg (by decide),if_pos (by decide)]
      exact sweep_compare hj _ _ _
    · have e : rise i x = rise ⟨-16,0⟩ x := by
        simp only [rise]
        split_ifs <;> first | rfl | omega
      rw [e]
  · exact le_rfl

theorem lower_reduced16 (hi : i.h ≤ -16) (hj : j.h = 0) (a b : Atm) :
    reduced i j a b ≤ reduced ⟨-16,0⟩ j a b := by
  have h := lower_vertical16 hi hj a b
  unfold reduced
  rw [high_then_low i ⟨-16,0⟩ j (by omega) (by decide) hj b (j01 a),
      skew_low16 hi hj,skew_low16 (i:=⟨-16,0⟩) le_rfl hj,
      sweep_vanish (by omega : i.h ≤ -15) (by simp only [east]; omega) hj,
      sweep_vanish (i:=⟨-16,0⟩) (k:=east ⟨-16,0⟩) (by decide) (by decide) hj]
  exact add_le_add_right (mul_le_mul_of_nonneg_left h (by norm_num)) _

theorem contact16 (hi : i.h ≤ -16) (hj : j.h = 0) (a b : Atm) :
    contact G join01 edge01 i j a b ≤ contact G join01 edge01 ⟨-16,0⟩ j a b := by
  rw [contact_reduced,contact_reduced,reduced_high16 hi (k:=⟨-16,0⟩) le_rfl hj]
  exact add_le_add_left (lower_reduced16 hi hj a b) _

theorem pass_le (l : Option Row) (a : Atm) {f g : Atm → ℝ} (h : ∀ p, f p ≤ g p) :
    pass G l a f ≤ pass G l a g := by
  cases l with
  | none => exact h a
  | some i => exact act_mono _ (growth.positive i a) (fun p ↦ h (some p))

theorem pass_eq (l : Option Row) (a : Atm) {f g : Atm → ℝ} (h : ∀ p, f p = g p) :
    pass G l a f = pass G l a g := congrArg (pass G l a) (funext h)

theorem pairValue16 (hi : i.h ≤ -16) (hj : j.h = 0) (l r : Option Row) (a b : Atm) :
    pairValue G join01 edge01 i j l r a b ≤
      pairValue G join01 edge01 ⟨-16,0⟩ j l r a b :=
  pass_le _ _ fun u ↦ pass_le _ _ fun v ↦ contact16 hi hj u v

theorem pair_through16 (hw : ShiftProfit W)
    (test : ∀ (d : ℤ) (m n : ℕ), 0 ≤ d → d ≤ 16 → m ≤ 2 → n ≤ 2 →
      (d=0 → m≤n) → (d=16 → m=0) → PairAt W ε lam d m n) :
    PairTests G join01 W edge01 ε lam := by
  refine pair_normal hw ?_
  intro d m n lo hm hn h
  by_cases hd : d < 16
  · exact test d m n lo (by omega) hm hn h (by omega)
  have hd' : 16 ≤ d := by omega
  intro l r a b ok
  have c := test 16 0 n (by decide) le_rfl (by decide) hn (by omega) (by omega)
    l r a b (gap_dense (by decide) hd' ok)
  have hi : (⟨-d,m⟩ : Row).h ≤ -16 := by simp only; omega
  rw [allowance_stable W (k:=⟨-16,0⟩) hi le_rfl rfl]
  exact (pairValue16 hi rfl l r a b).trans c

end EdenTri.Clip
#check EdenTri.Clip.pair_through16
#print axioms EdenTri.Clip.contact16
#print axioms EdenTri.Clip.pair_through16
