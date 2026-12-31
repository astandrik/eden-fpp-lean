import Q7GainLow
import Q7SlopeCredit

/-! Two coarse comparison estimates for the signed terms when the lower
leader is moved up to −16. The constants rely on the larger working scale. -/
noncomputable section
namespace EdenQuad.Gap
open Paid Cash Gain
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 22000

def dense : Row := ⟨-16,0⟩

theorem ordinary_fee {j : Row} (a : Atm) {v : Pt} (h : v.1 < j.h) :
    height j a * (1/100) ≤ charge j a (some v) :=
  (mul_le_mul_of_nonneg_left (negative_alpha j v h) (height_nonneg j a)).trans
    (income j a (some v))

theorem shifted_fee {j : Row} (a v : Pt) (h : v.1 < j.h) (d : ℤ)
    (near : (a.1 - min j.h (v.1+12)).natAbs ≤ d.natAbs+48) :
    decay d * (1/20000000) ≤ (1/25000:ℝ)*charge j (some a) (some v) := by
  have pay := anchored_low j v (some a) h
  simp only [height] at pay
  have e := Slope.close_bound d _ 48 near
  have bound : (1:ℝ)/20000000 ≤ rho^48/100/25000 := by norm_num [rho]
  linarith only [pay,e,mul_le_mul_of_nonneg_left bound (dp0 d)]

theorem first_moment (i : Row) (y : Pt) (h : i.h ≤ y.1) :
    ap i (some y) (fun v ↦ |ht v-(y.1:ℝ)|) ≤ 1 := by
  rw [act_row i y.1 y.2,max_eq_left h]
  refine le_trans ?_ (norm_fee (key i y.1 y.2))
  apply le_of_eq
  exact act_congr _ (by intro p _; simp [ht,shiftAtm01])

theorem lower_payment {i j : Row} (b : Atm) (y : Pt)
    (lo : i.h ≤ y.1) (hi : y.1 ≤ j.h-4) :
    height j b / 200 ≤ ap i (some y) (charge j b) := by
  have h (p : Pt) :
      height j b ≤ 100 * charge j b (some p) + height j b / 4 * |ht (some p)-(y.1:ℝ)| := by
    by_cases h0 : p.1 < j.h
    · have q := ordinary_fee (j:=j) b h0
      have e : 0 ≤ height j b / 4 * |ht (some p)-(y.1:ℝ)| :=
        mul_nonneg (div_nonneg (height_nonneg _ _) (by norm_num)) (abs_nonneg _)
      linarith only [q,e]
    have h1 : (4:ℝ) ≤ |ht (some p)-(y.1:ℝ)| := by
      rw [ht]
      refine le_trans ?_ (le_abs_self _)
      exact_mod_cast (show 4 ≤ p.1-y.1 by omega)
    linarith only [charge_nonneg j b (some p),mul_le_mul_of_nonneg_left h1 (height_nonneg j b)]
  have q : act (G i (some y)) (fun _ ↦ height j b) ≤
      act (G i (some y)) (fun p ↦ 100 * charge j b p + height j b / 4 * |ht p-(y.1:ℝ)|) :=
    act_mono _ (growth.positive _ _) h
  rw [act_const growth,act_add,act_mul,act_mul] at q
  have e := mul_le_mul_of_nonneg_left (first_moment i y lo) (height_nonneg j b)
  unfold ap at *
  linarith only [q,e,height_nonneg j b]

theorem old_loss {i j : Row} (hi : i.h ≤ -16) (hj : j.h = 0)
    (b x y : Pt) (close : |x.1-b.1| ≤ 21) :
    -corr i (some x) (some y) ≤ (1/25000:ℝ)*ap i (some y) (charge j (some b)) := by
  have cb := abs_le.mp close
  by_cases y6 : y.1-i.h = 6
  · rw [corr,height,adjustment,deduction,cutAmt,if_pos y6]
    have k : act (G i (some y)) (fun _ ↦ decay (x.1-i.h)*(1/20000000)) ≤
        act (G i (some y)) (fun p ↦ (1/25000:ℝ)*charge j (some b) p) := by
      apply Clip.act_mono_live _ (growth.positive _ _)
      intro v hv _
      have a := Clip.upper_support i y.1 y.2 v hv
      have u := Clip.min_level i (some y) v hv
      refine shifted_fee (j:=j) b v.2 (by omega) _ ?_
      omega
    rw [act_const growth,act_mul] at k
    unfold ap
    push_cast
    linarith only [k]
  have q : 0 ≤ adjustment i (some y) := by
    simp only [adjustment,deduction,cutAmt,if_neg y6]
    split <;> norm_num
  exact (neg_nonpos.mpr (mul_nonneg (height_nonneg _ _) q)).trans
    (mul_nonneg (by norm_num) (ap_nonneg _ _ _ (charge_nonneg _ _)))

theorem new_cost {i j : Row} (hi : i.h ≤ -16) (hj : j.h = 0)
    (b x y : Pt) (close : |x.1-b.1| ≤ 21) :
    corr dense (some x) (some y) ≤ (1/100000:ℝ)*ap i (some y) (charge j (some b)) := by
  have cb := abs_le.mp close
  by_cases gain : 7 ≤ y.1-dense.h ∧ y.1-dense.h ≤ 12
  · have ya : y.1 ≥ -9 ∧ y.1 ≤ -4 := by simp only [dense] at gain;omega
    have e := lower_payment (i:=i) (j:=j) (some b) y (by omega) (by omega)
    rw [height] at e
    have q := Slope.close_bound (x.1-dense.h) (b.1-j.h) 37 (by simp only [dense];omega)
    have c : (300:ℝ)/10^12 ≤ rho^37/200/100000 := by norm_num [rho]
    rw [corr,height,adjustment,deduction,cutAmt,if_neg (by omega),if_pos gain]
    push_cast
    linarith only [q,e,mul_le_mul_of_nonneg_left c (dp0 (x.1-dense.h))]
  have h0 : adjustment dense (some y) ≤ 0 := by
    simp only [adjustment,deduction,cutAmt,if_neg gain]
    split <;> norm_num
  exact (mul_nonpos_of_nonneg_of_nonpos (height_nonneg _ _) h0).trans
    (mul_nonneg (by norm_num) (ap_nonneg _ _ _ (charge_nonneg _ _)))

theorem gain_change {i j : Row} (hi : i.h ≤ -16) (hj : j.h = 0)
    (b x : Pt) (close : |x.1-b.1| ≤ 21) (y : Atm) :
    corr dense (some x) y ≤ corr i (some x) y + (1/20000:ℝ)*ap i y (charge j (some b)) := by
  rcases y with _|v
  · simp only [corr,adjustment,mul_zero,zero_add]
    exact mul_nonneg (by norm_num) (ap_nonneg _ _ _ (charge_nonneg _ _))
  linarith only [old_loss hi hj b x v close,new_cost hi hj b x v close]

theorem outside_change {j : Row} (hj : j.h=0) (r : Option Row) (b : Atm)
    (v : Pt) (hv : v.1 ≤ -12) :
    height j b / 4000000 ≤ Wallet.outside corr r (some v) b +
      (1/20000:ℝ) * charge j b (some v) := by
  have a := ordinary_fee (j:=j) b (v:=v) (by omega)
  suffices h : -(Wallet.outside corr r (some v) b) ≤ (1/40000:ℝ) * charge j b (some v) by
    linarith only [h,a]
  have pos := mul_nonneg (by norm_num : 0 ≤ (1/40000:ℝ)) (charge_nonneg j b (some v))
  rcases r with _|t
  · simpa only [Wallet.outside,neg_zero] using pos
  rcases b with _|p
  · simpa only [Wallet.outside,corr,adjustment,mul_zero,neg_zero] using pos
  by_cases h : p.1-t.h=6
  · have z := anchored_low j v (some p) (by omega)
    rw [height] at z
    have y := Slope.close_bound (v.1-t.h) (p.1-min j.h (v.1+12)) 6 (by omega)
    have c : (50000:ℝ)/10^12 ≤ rho^6/100/40000 := by norm_num [rho]
    rw [Wallet.outside,corr,height,adjustment,deduction,cutAmt,if_pos h]
    push_cast
    linarith only [z,y,mul_le_mul_of_nonneg_left c (dp0 (v.1-t.h))]
  have q : 0 ≤ adjustment t (some p) := by
    simp only [adjustment,deduction,cutAmt,if_neg h]
    split <;> norm_num
  exact (neg_nonpos.mpr (mul_nonneg (height_nonneg _ _) q)).trans pos

theorem outside_new {j : Row} (hj : j.h=0) (r : Option Row) (b : Atm)
    (v : Pt) (lo : -18 ≤ v.1) (hi : v.1 ≤ -12) :
    Wallet.outside corr r (some v) b ≤ height j b / 4000000 := by
  have p := div_nonneg (height_nonneg j b) (by norm_num : 0 ≤ (4000000:ℝ))
  rcases r with _|t
  · exact p
  rcases b with _|z
  · simpa only [Wallet.outside,corr,adjustment,mul_zero] using p
  by_cases h : 7 ≤ z.1-t.h ∧ z.1-t.h ≤ 12
  · have d := Slope.close_bound (v.1-t.h) (z.1-j.h) 30 (by omega)
    have a : (300:ℝ)/10^12 ≤ rho^30/4000000 := by norm_num [rho]
    rw [Wallet.outside,corr,height,height,adjustment,deduction,cutAmt,if_neg (by omega),if_pos h]
    push_cast
    linarith only [d,mul_le_mul_of_nonneg_left a (dp0 (v.1-t.h))]
  have h0 : adjustment t (some z) ≤ 0 := by
    simp only [adjustment,deduction,cutAmt,if_neg h]
    split <;> norm_num
  exact (mul_nonpos_of_nonneg_of_nonpos (height_nonneg _ _) h0).trans p

end EdenQuad.Gap
#print axioms EdenQuad.Gap.gain_change
#print axioms EdenQuad.Gap.outside_change
#print axioms EdenQuad.Gap.outside_new
