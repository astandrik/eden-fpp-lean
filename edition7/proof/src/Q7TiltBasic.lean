import Q7TiltCode
import Q7SepCost
import Q7Shape

noncomputable section
namespace EdenQuad.Tilt
open Paid Cash GridFee
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

def fee : ℝ := 7778/10^8
def weight (u : Msk) (p : Pt) : ℝ := (gain u p:ℝ)/2^60
def alpha (i : Row) : Atm → ℝ
  | none => weight (cls i) (-12,0)
  | some p => weight (cls i) (p.1-i.h,p.2)

def decay (x : ℤ) : ℝ := Adapt.h Adapt.shape78 x
def height (i : Row) : Atm → ℝ
  | none => 0
  | some p => decay (p.1-i.h)

def profit (i : Row) (p : Pt) : ℤ :=
  (gain (cls i) (p.1-i.h,p.2) : ℤ) * 2^35 * 7778 / 10^8

def tilt (x : ℤ) : ℤ :=
  K * tuning x * 193^x.natAbs / (1000 * 200^x.natAbs)

theorem tuning_eq (x : ℤ) : (tuning x : ℝ) = Adapt.shape78 x * 1000 := by
  unfold tuning Adapt.shape78
  split_ifs <;> norm_num

theorem tuning_nonneg (x : ℤ) : 0 ≤ tuning x := by unfold tuning; split_ifs <;> decide

theorem bound_all (u : Msk) (p : Pt) : gain u p ≤ 2^60 := by
  obtain ⟨y,t⟩ := p
  by_cases l : y < -12
  · have g := gain_bound u 0 t
    have eq : gain u (y,t) = gain u (-12,t) := by
      simp only [gain,show ¬y≥13 by omega, if_false, show (y+12).toNat = 0 by omega]
      rfl
    rw [eq]
    exact g
  by_cases h : 13 ≤ y
  · exact (show gain u (y,t) = 0 by simp [gain,h]).le.trans (by norm_num)
  let k : Fin 26 := ⟨(y+12).toNat,by omega⟩
  have r : (k.val:ℤ)-12 = y := by dsimp [k];omega
  exact r ▸ gain_bound u k t

theorem profit_zero (i : Row) (p : Pt) (hp : i.h+13 ≤ p.1) : profit i p = 0 := by
  simp [profit,gain,show p.1-i.h≥13 by omega]

theorem profit_bound (i : Row) (p : Pt) :
    0 ≤ profit i p ∧ (profit i p:ℝ) ≤ alpha i (some p) * A * fee := by
  constructor
  · exact Int.ediv_nonneg (by positivity) (by norm_num)
  apply le_of_mul_le_mul_right _ (show (0:ℝ)<((10^8:ℤ):ℝ) by norm_num)
  refine (divNat _ _ (by norm_num : (0:ℤ) < 10^8)).trans ?_
  rw [alpha,weight,A,Tilt.fee]
  push_cast
  exact le_of_eq (by ring)

theorem profit_cap (i : Row) (p : Pt) : 0 ≤ profit i p ∧ profit i p ≤ K := by
  have h := bound_all (cls i) (p.1-i.h,p.2)
  refine ⟨(profit_bound i p).1,?_⟩
  unfold profit K
  omega

theorem tilt_bound (x : ℤ) : 0 ≤ tilt x ∧ (tilt x:ℝ) ≤ decay x * K := by
  constructor
  · exact Int.ediv_nonneg (mul_nonneg (mul_nonneg Kp.le (tuning_nonneg _))
      (by positivity)) (by positivity)
  have ht : 0 < (1000 * 200^x.natAbs:ℤ) := by positivity
  apply le_of_mul_le_mul_right _ (show (0:ℝ) < ((1000 * 200^x.natAbs:ℤ):ℝ) by positivity)
  refine (divNat _ _ ht).trans_eq ?_
  unfold decay Adapt.h Gain.decay rho
  push_cast
  rw [tuning_eq,div_pow]
  field_simp

theorem decay_cap (x : ℤ) : decay x ≤ 1 := by
  by_cases b : x.natAbs < 2
  · have t : x=0 ∨ x=1 ∨ x=(-1) := by omega
    rcases t with a|a|a <;> subst x <;> norm_num [decay,Adapt.h,Adapt.shape78,Gain.decay,rho]
  exact (mul_le_mul_of_nonneg_left
    (pow_le_pow_of_le_one small.1.le small.2.le (le_of_not_gt b))
    (zero_le_one.trans (Adapt.shape78_ok.one x))).trans (Adapt.shape78_ok.max x)

theorem tilt_cap (x : ℤ) : 0 ≤ tilt x ∧ tilt x ≤ K := by
  have a := (tilt_bound x).2.trans (mul_le_of_le_one_left kpos.le (decay_cap x))
  exact ⟨(tilt_bound x).1,by exact_mod_cast a⟩

end EdenQuad.Tilt
#print axioms EdenQuad.Tilt.profit_bound
#print axioms EdenQuad.Tilt.profit_cap
#print axioms EdenQuad.Tilt.tilt_bound
#print axioms EdenQuad.Tilt.tilt_cap
