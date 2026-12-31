import Q7TiltBasic
import Q7TiltPay0
import Q7TiltPay1
import Q7TiltPay2
import Q7TiltPay3
import Q7TTransmit

/-! Decode all 168064 inequalities. The high bits are sign tests only after a
    separate bound excludes a carry between adjacent coefficients. -/
noncomputable section
namespace EdenQuad.Tilt
open Cash Paid Packet Finset
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 300000

theorem poly_eq (n : ℕ) : poly n = series n raised := by
  induction n with
  | zero => simp [poly,series]
  | succ n ih =>
    rw [poly,ih,series,series,sum_range_succ]
    simp [Nat.shiftLeft_eq]

theorem token (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13) :
    test u s p = true := by
  rcases p with ⟨y,t⟩
  change -12 ≤ y at l
  change y ≤ 13 at h
  let k : Fin 26 := ⟨(y+12).toNat,by omega⟩
  have h0 : (k.val:ℤ)-12=y := by dsimp [k];omega
  rw [← h0]
  fin_cases u
  · exact tests0 k s t
  · exact tests1 k s t
  · exact tests2 k s t
  · exact tests3 k s t

theorem price_series (u : Msk) (p : Pt) :
    series 101 (cost u p) =
      mainTerm u p * poly 101 - adjust p * Gain.poly 101 := by
  rw [poly_eq,Gain.poly_eq,← Packet.scale,← Packet.scale,← Packet.minus]
  rfl

def rate (u : Msk) (p : Pt) (x : ℤ) : ℝ :=
  weight u p * Adapt.shape78 x - Gain.deduction p.1

def diff (u : Msk) (p : Pt) (i : ℕ) :=
  (gain u p:ℤ) * (10^9) * tuning ((i:ℤ)-50) - Gain.cutAmt p.1 * 2^60

theorem eq_diff (u : Msk) (p : Pt) (i : ℕ) :
    cost u p i = (den01:ℤ) * Gain.mult * (diff u p i * Gain.curve i) := by
  unfold cost diff mainTerm adjust raised
  ring

theorem cap (u : Msk) (p : Pt) (i : ℕ) (hi : i < 101) :
    |cost u p i| ≤ 2 * (den01:ℤ) * denom := by
  have a := Gain.curve_bound ⟨i,hi⟩
  change 0 ≤ Gain.curve i ∧ Gain.curve i ≤ 200^50 at a
  have b : (gain u p:ℤ) ≤ 2^60 := by exact_mod_cast bound_all u p
  have c : |diff u p i| ≤ 2*(2^60*10^12:ℤ) := by
    have hc : -50000 ≤ Gain.cutAmt p.1 ∧ Gain.cutAmt p.1 ≤ 300 := by
      unfold Gain.cutAmt; split_ifs <;> omega
    have ht : tuning ((i:ℤ)-50) ≤ 1073 := by unfold tuning; split_ifs <;> decide
    have hm := mul_le_mul b ht (tuning_nonneg _) (by positivity)
    have hp := mul_nonneg (Int.natCast_nonneg (gain u p)) (tuning_nonneg ((i:ℤ)-50))
    rw [diff,abs_le,mul_right_comm]
    omega
  have d := mul_le_mul c a.2 a.1 (by positivity)
  have e := mul_le_mul_of_nonneg_left d (mul_nonneg (Int.natCast_nonneg den01) Gain.base.1)
  rw [eq_diff,abs_mul,abs_of_nonneg (mul_nonneg (Int.natCast_nonneg den01) Gain.base.1),
    abs_mul,abs_of_nonneg a.1]
  refine e.trans_eq ?_
  rw [← Gain.base.2.1]
  ring

theorem decode (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13) :
    ∀ i < 101, cost u p i ≤ net u s p i := by
  have mag (i : ℕ) (hi : i < 101) :
      |net u s p i - cost u p i| < (2:ℤ)^1535 := by
    refine (abs_sub _ _).trans_lt ((add_le_add (exact_room u s p l h i hi)
      (cap u p i hi)).trans_lt ?_)
    linarith only [Gain.base.2.2]
  have y := token u s p l h
  rw [test,amount_eq _ _ _ h,← price_series,← Packet.minus] at y
  exact fun i hi ↦ sub_nonneg.mp (series_nonneg _ mag y i hi)

theorem scale_eq (u : Msk) (p : Pt) (x : ℤ) (l : -50 ≤ x) (h : x ≤ 50) :
    rate u p x * Gain.decay x * ((denom:ℝ)*den01) =
    ((cost u p (x+50).toNat:ℤ):ℝ) := by
  have e : ((Gain.mult:ℝ) * ((2:ℝ)^60 * 10^12 * 200^50)) = denom := by
    exact_mod_cast Gain.base.2.1
  have m : x.natAbs ≤ 50 := by omega
  have r : (200:ℝ)^50 = 200^(50-x.natAbs) * 200^x.natAbs := by
    rw [← pow_add,Nat.sub_add_cancel m]
  rw [eq_diff]
  unfold rate weight Gain.deduction Gain.decay rho diff Gain.curve
  rw [show (((x+50).toNat:ℤ)-50)=x by omega]
  push_cast
  rw [tuning_eq,← e,r,div_pow]
  field_simp
  ring


theorem quote_eq (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13)
    (x : ℤ) (lo : -50 ≤ x) (hi : x ≤ 50) :
    lookup true (some (x,s)) (some p) + rate u p x * Gain.decay x ≤
      act (lift u 0 (some p)) (lookup false (some (x,s))) + beta := by
  let i : ℕ := (x+50).toNat
  have h0 : (i:ℤ)-50 = x := by dsimp [i];omega
  have n := decode u s p l h i (by dsimp [i];omega)
  have key (q : Pt) (a : -22 ≤ q.1) (b : q.1 ≤ 22) (k : Bool) :
      lookup k (some (x,s)) (some q) * denom = (read k s q i : ℝ) := by
    simp only [lookup,Cash.read,h0]
    rw [Cash.inside _ _ _ _ (by omega) (by omega),tab,div_mul_cancel₀ _ dp.ne']
  have eq (r : Row01) (w : ∀ q ∈ r, -2 ≤ q.2.1 ∧ q.2.1 ≤ 22) :
      act (weights01 r) (lookup false (some (x,s))) * ((denom:ℝ)*den01) =
      (score01 r (fun q ↦ read false s q i):ℝ) := by
    induction r with
    | nil => simp [act,weights01,score01]
    | cons y r ih =>
      have a := w y (List.mem_cons_self ..)
      have b := ih fun q hq ↦ w q (List.mem_cons_of_mem _ hq)
      simp only [act,weights01,List.map_cons,List.sum_cons] at b ⊢
      rw [add_mul,b,score01,Int.cast_add,Int.cast_mul,Int.cast_natCast]
      congr 1
      rw [← mul_assoc,mul_assoc _ (lookup _ _ _) _,key y.2 (by omega) a.2 false,
          div_mul_eq_mul_div,div_mul_cancel₀ _ den01_real_pos.ne']
  apply le_of_mul_le_mul_right _ (mul_pos dp den01_real_pos)
  rw [lift,raw01_zero,add_mul,add_mul,eq _ (span u p h),scale_eq _ _ _ lo hi,← mul_assoc,
      key p (by omega) (by omega) true,← mul_assoc,beta_eq]
  have z : (cost u p i:ℝ) ≤ (net u s p i:ℝ) := by exact_mod_cast n
  simp only [net,Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_natCast] at z
  change ((read true s p i:ℝ)*den01 + (cost u p i:ℝ)) ≤ _
  linarith only [z]

end EdenQuad.Tilt
#print axioms EdenQuad.Tilt.quote_eq
#print axioms EdenQuad.Tilt.decode
