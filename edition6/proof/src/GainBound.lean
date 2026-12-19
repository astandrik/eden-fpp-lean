import GainPay0
import GainPay1
import GainPay2
import TrTransmit

/-! Every signed lane gives a certified lower bound for a single insertion.
The additional price factors into a marked coefficient and distance decay. -/
noncomputable section
namespace EdenTri.Gain
open Cash Paid Packet Finset
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 18000
set_option exponentiation.threshold 2048

def decay (x : ℤ) : ℝ := rho ^ x.natAbs
def weight (u : Msk) (p : Pt) : ℝ := (gain u p:ℝ) / 2^60

theorem wp (u : Msk) (p : Pt) : 0 ≤ weight u p := by unfold weight; positivity

theorem dp0 (x : ℤ) : 0 ≤ decay x := pow_nonneg small.1.le _

theorem poly_eq (n : ℕ) : poly n = series n curve := by
  induction n with
  | zero => simp [poly,series]
  | succ n ih =>
    rw [poly,ih,series,series,sum_range_succ]
    simp [Nat.shiftLeft_eq]

theorem token (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13) :
    check u s p = true ∧ gain u p ≤ 2^60 := by
  rcases p with ⟨y,t⟩
  change -12 ≤ y at l
  change y ≤ 13 at h
  let k : Fin 26 := ⟨(y+12).toNat,by omega⟩
  have h0 : (k.val:ℤ)-12=y := by dsimp [k];omega
  rw [← h0]
  refine ⟨?_, gain_bound u k t⟩
  fin_cases u
  · exact tests0 k s t
  · exact tests1 k s t
  · exact tests2 k s t

theorem cap (u : Msk) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13)
    (i : ℕ) (hi : i < 101) :
    0 ≤ order u p * curve i ∧ order u p * curve i ≤ (den01:ℤ)*denom := by
  have a := curve_bound ⟨i,hi⟩
  change 0 ≤ curve i ∧ curve i ≤ 200^50 at a
  have b : (gain u p:ℤ) ≤ 2^60 := by exact_mod_cast (token u 0 p l h).2
  have c := mul_le_mul b a.2 a.1 (by norm_num)
  have e := mul_le_mul_of_nonneg_left c base.1
  have d := mul_le_mul_of_nonneg_left e (Int.natCast_nonneg den01)
  rw [base.2.1] at d
  unfold order
  have hb := base.1
  have ha := a.1
  refine ⟨by positivity,?_⟩
  rw [mul_assoc,mul_assoc]
  exact d

theorem num_bound (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13)
    (i : ℕ) (hi : i < 101) :
    |net u s p i - order u p * curve i| < (2:ℤ)^1535 := by
  have a := magnitude u s p l h i hi
  have b := cap u p l h i hi
  have c := decoded u s p l h i hi
  have d := mul_nonneg (Int.natCast_nonneg den01) (add_nonneg denom_pos.le beta_data.1.le)
  rw [abs_lt]
  constructor
  · linarith only [b.2,c,d,base.2.2]
  · linarith only [b.1,(abs_lt.mp a).2]

theorem decode (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13) :
    ∀ i < 101, order u p * curve i ≤ net u s p i := by
  have y := (token u s p l h).1
  rw [check,bill,amount_eq _ _ _ h,poly_eq,← Packet.scale,← Packet.minus] at y
  exact fun i hi ↦ sub_nonneg.mp (series_nonneg _ (num_bound u s p l h) y i hi)

theorem scale_eq (u : Msk) (p : Pt) (x : ℤ) (l : -50 ≤ x) (h : x ≤ 50) :
    weight u p * decay x * ((denom:ℝ)*den01) =
    ((order u p * curve (x+50).toNat : ℤ):ℝ) := by
  have e : ((mult:ℝ) * ((2:ℝ)^60 * 200^50)) = denom := by exact_mod_cast base.2.1
  have m : x.natAbs ≤ 50 := by omega
  have r : (200:ℝ)^50 = 200^(50-x.natAbs) * 200^x.natAbs := by
    rw [← pow_add,Nat.sub_add_cancel m]
  unfold weight decay rho order curve
  rw [show (((x+50).toNat:ℤ)-50)=x by omega]
  push_cast
  rw [← e,r,div_pow]
  field_simp

theorem quote_eq (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13)
    (x : ℤ) (lo : -50 ≤ x) (hi : x ≤ 50) :
    lookup true (some (x,s)) (some p) + weight u p * decay x ≤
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
  have z : ((order u p * curve i : ℤ):ℝ) ≤ (net u s p i:ℝ) := by exact_mod_cast n
  simp only [net,Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_natCast] at z
  simp only [Int.cast_mul]
  change ((read true s p i:ℝ)*den01 + (order u p:ℝ) * (curve i:ℝ)) ≤ _
  linarith only [z]

end EdenTri.Gain
#print axioms EdenTri.Gain.quote_eq
#print axioms EdenTri.Gain.decode
