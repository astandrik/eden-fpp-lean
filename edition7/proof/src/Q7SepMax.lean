import Q7SepBit
import Q7SepOper

/-! Uniform bounds for every auxiliary charge. Only nonnegative entries are truncated. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

theorem gain_le (u : Msk) (p : Pt) : Gain.gain u p ≤ 2^60 := by
  let k : Fin 26 := ⟨(max (-12) (min p.1 13)+12).toNat,by omega⟩
  have h := Gain.gain_bound u k p.2
  have e : (k.val:ℤ)-12 = max (-12) (min p.1 13) := by dsimp [k];omega
  rw [e] at h
  unfold Gain.gain at h ⊢
  simp only at h
  split
  · decide
  next cond =>
    rw [if_neg (by omega),show (max (-12) (min p.1 13)+12).toNat = (p.1+12).toNat by omega] at h
    exact h

theorem baseG_le (i : Row) (p : Pt) : baseG i p ≤ K := by
  have a : (Gain.gain (cls i) (p.1-i.h,p.2) : ℤ) * 11265 * 256 ≤ K := by
    have b : (Gain.gain (cls i) (p.1-i.h,p.2) : ℤ) ≤ 2^60 := by
      exact_mod_cast gain_le (cls i) (p.1-i.h,p.2)
    unfold K
    omega
  unfold baseG
  have h := mul_le_mul a (rad_le i.h.natAbs) (rad_bound _).1 Kp.le
  exact (Int.ediv_le_ediv Kp h).trans_eq (Int.mul_ediv_cancel _ Kp.ne')

theorem baseG_abs (i : Row) (p : Pt) : |baseG i p| ≤ K := by
  rw [abs_of_nonneg (baseG_bound _ _).1]
  exact baseG_le _ _

theorem bonus_le (i j : Row) (p : Pt) : |bonus i j p| ≤ 2*K := by
  have b := (abs_le.mp (mass_bound i p _ Kp.le (baseG_abs j))).2
  rw [abs_of_nonneg (bonus_bound _ _ _).1,bonus,two_mul]
  exact add_le_add (baseG_le _ _) ((Int.ediv_le_ediv Kp b).trans_eq
    (Int.mul_ediv_cancel _ Kp.ne'))

def initG (t : ℕ) (z : ℤ) := baseG (gate t z) (pin t z)
def chargeNum (i j : Row) (t : ℕ) (z : ℤ) :=
  K * initG t z + push t z (bonus i j)

theorem chargeSize (i j : Row) (t : ℕ) (z : ℤ) :
    0 ≤ chargeNum i j t z ∧ chargeNum i j t z < 2^191 := by
  have q := costBound (fun x ↦ bonus i j (slide z x)) (show 0 ≤ 2*K by decide)
    (t:=t) (fun _ _ ↦ bonus_le i j _)
  have a : |push t z (bonus i j)| ≤ K*(2*K) := q
  refine ⟨add_nonneg (mul_nonneg Kp.le (baseG_bound _ _).1)
      (cost_nonneg _ (fun _ _ ↦ (bonus_bound _ _ _).1)),?_⟩
  exact lt_of_le_of_lt (add_le_add (mul_le_mul_of_nonneg_left (baseG_le _ _) Kp.le)
    (abs_le.mp a).2) (by decide +kernel)

theorem chargeEq (i j : Row) {t : ℕ} (ht : t<416) (z : ℤ) :
    chargeI i j t z = chargeNum i j t z / 2^94 := by
  unfold chargeI bill via chargeNum initG
  rw [(gate_idx ht z).1,(gate_idx ht z).2,add_comm (baseG _ _),← Int.add_mul_ediv_left _ _ Kp.ne',
    add_comm]
  rfl

def payI (H : ℤ) (B L : Four) := scaled (K*H+dot B L)
theorem paidI {H : ℤ} {B L : Four} {i j : Row}
    (h : Matches H K initG) (b : Correct B) (l : Strips L (bonus i j)) :
    Matches (payI H B L) (2^97) (chargeI i j) := by
  have s : Matches (K * H + dot B L) (|K| * K + 4*K*(2*K)) (chargeNum i j) :=
    (h.mul K).add (match_dot b l (by decide) (fun p _ _ ↦ bonus_le i j p))
  exact (s.scale (by decide +kernel) (fun t _ z _ _ ↦ chargeSize i j t z)).congr
    fun t ht z _ _ ↦ (chargeEq i j ht z).symm

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.bonus_le
#print axioms EdenQuad.GridFee.chargeEq
#print axioms EdenQuad.GridFee.paidI
