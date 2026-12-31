import Q7GainShift

/-! At and below the blank slot one may use any smaller leader above that
slot. The translated insertion increases its first price monotonically. -/
noncomputable section
namespace EdenQuad.Gain
open Cash Paid
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

theorem negative_grid : ∀ (u : Msk) (k : Fin 12) (s : Fin 4),
    2^60 ≤ gain u ((k.val:ℤ)-12,s) * 100 := by decide +kernel

theorem negative_alpha (i : Row) (p : Pt) (h : p.1 < i.h) :
    1/100 ≤ alpha i (some p) := by
  let d := max (-12) (p.1-i.h)
  let k : Fin 12 := ⟨(d+12).toNat,by unfold d;omega⟩
  have eq : (k.val:ℤ)-12 = d := by dsimp [k,d];omega
  have z := negative_grid (cls i) k p.2
  rw [eq] at z
  have e : gain (cls i) (d,p.2) = gain (cls i) (p.1-i.h,p.2) := by
    have hd : d<0 := by unfold d;omega
    simp only [gain,if_neg (show ¬ d ≥ 13 by omega),
      if_neg (show ¬ p.1-i.h ≥ 13 by omega)]
    rw [show (d+12).toNat=(p.1-i.h+12).toNat by unfold d;omega]
  rw [e] at z
  rw [alpha,weight,div_le_div_iff₀ (by norm_num) (by positivity),one_mul]
  exact_mod_cast z

theorem zero_low (i : Row) (p : Pt) (h : p.1 < i.h) :
    adjustment i (some p) = 0 := by
  simp [adjustment,deduction,cutAmt,show p.1-i.h ≠ 6 by omega,show ¬ 7 ≤ p.1-i.h by omega]

theorem raise_low (i j : Row) (p : Pt) (a : Atm) (eq : j.m=i.m)
    (lo : p.1+12 ≤ j.h) (le : j.h ≤ i.h) :
    charge j a (some p) ≤ charge i a (some p) := by
  have h : act (G j (some p)) (W a) ≤ act (G i (some p)) (W a) := by
    rw [Clip.G_low j p.1 p.2 (by omega),Clip.G_low i p.1 p.2 (by omega)]
    unfold G lift raw01
    rw [act_shiftRow01,act_shiftRow01,show cls j = cls i by simp [cls,eq]]
    have pos : ∀ t ∈ weights01 (table01 (cls i) none), 0 ≤ t.1 := by
      intro t ht
      obtain ⟨u,_,rfl⟩ := List.mem_map.mp ht
      exact div_nonneg (Nat.cast_nonneg _) den01_real_pos.le
    exact act_mono _ pos (fun q ↦ after false _ _ q.2 a (add_le_add_left le _))
  simp only [charge,Wallet.applied,corr,zero_low i p (by omega),zero_low j p (by omega),
    mul_zero,add_zero]
  exact sub_le_sub h le_rfl

theorem anchored_low (i : Row) (p : Pt) (a : Atm) (h : p.1 < i.h) :
    height ⟨min i.h (p.1+12),i.m⟩ a * (1/100) ≤ charge i a (some p) := by
  let j : Row := ⟨min i.h (p.1+12), i.m⟩
  have step : height j a * (1/100) ≤ charge j a (some p) :=
    (mul_le_mul_of_nonneg_left (negative_alpha j p (by simp only [j];omega))
      (height_nonneg _ _)).trans (income j a (some p))
  by_cases high : p.1+12 ≤ i.h
  · exact step.trans (raise_low i j p a rfl (by simp only [j];omega) (min_le_left _ _))
  have e : j = i := by simp [j,min_eq_left (not_le.mp high).le]
  exact step.trans (le_of_eq (by rw [e]))

theorem high_prefix (i l : Row) (x : Pt) (v : Atm) (h : x.1 < l.h) :
    corr i (some x) v ≤ (1/50000:ℝ)*charge l v (some x) := by
  have nn := mul_nonneg (by norm_num : 0 ≤ (1/50000:ℝ)) (charge_nonneg l v (some x))
  by_cases hpos : adjustment i v ≤ 0
  · exact (mul_nonpos_of_nonneg_of_nonpos (height_nonneg _ _) hpos).trans nn
  rcases v with _|⟨y,r⟩
  · exact (hpos le_rfl).elim
  have e : 7 ≤ y-i.h ∧ y-i.h ≤ 12 := by
    simp only [adjustment,deduction,cutAmt] at hpos
    split_ifs at hpos <;> norm_num at hpos
    omega
  have ca : adjustment i (some (y,r)) = 300/10^12 := by
    norm_num [adjustment,deduction,cutAmt,show y-i.h ≠ 6 by omega,e]
  have a := anchored_low l x (some (y,r)) h
  have d : height i (some x) * rho^24 ≤
      height ⟨min l.h (x.1+12),l.m⟩ (some (y,r)) := by
    rw [height,height,decay,decay,← pow_add]
    exact pow_le_pow_of_le_one small.1.le small.2.le (by dsimp only;omega)
  have aux : (300:ℝ)/10^12 ≤ rho^24 * (1/100) / 50000 := by norm_num [rho]
  rw [corr,ca]
  apply le_trans (mul_le_mul_of_nonneg_left aux (height_nonneg _ _))
  linarith only [d,a]

end EdenQuad.Gain
#print axioms EdenQuad.Gain.anchored_low
#print axioms EdenQuad.Gain.high_prefix
