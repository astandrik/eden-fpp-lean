import GainRound

/-! Lower dyadic charges for an arbitrary insertion, with no sign assumptions on the contact. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 10000

def rad (n : ℕ) : ℤ := K * 197^n / 200^n
def baseG (i : Row) (p : Pt) : ℤ :=
  (Gain.gain (cls i) (p.1-i.h,p.2) : ℤ) * rad i.h.natAbs / K
def slide (z : ℤ) (p : Pt) : Pt := (z+p.1,p.2)
def push (t : ℕ) (z : ℤ) (f : Pt → ℤ) := cost t (fun p ↦ f (slide z p))
def via (i : Row) (p : Pt) (f : Pt → ℤ) : ℤ :=
  push (key i p.1 p.2) (max p.1 i.h) f / K
def bonus (i j : Row) (p : Pt) : ℤ := baseG i p + via i p (baseG j)
def bill (l i j : Row) (p : Pt) : ℤ := (baseG l p + via l p (bonus i j)) / 2048
def level (l : Row) (p : Pt) : ℤ := rad (cover (max p.1 l.h) p.1)

theorem Kp : 0 < K := by decide +kernel
theorem Ap : 0 < A := by decide +kernel
theorem Mp : 0 < M := by decide +kernel

theorem divNat (a b : ℤ) (h : 0 < b) : ((a / b:ℤ):ℝ) * (b:ℝ) ≤ a := by
  exact_mod_cast Int.ediv_mul_le a h.ne'

theorem rad_bound (n : ℕ) : 0 ≤ rad n ∧ (rad n:ℝ) ≤ K*rho^n := by
  constructor
  · exact Int.ediv_nonneg (mul_nonneg Kp.le (by positivity)) (by positivity)
  unfold rad rho
  rw [div_pow,← mul_div_assoc,le_div_iff₀ (by positivity)]
  simpa only [Int.cast_pow,Int.cast_ofNat,Int.cast_mul] using
    divNat (K * 197^n) (200^n) (by positivity)

theorem rad_le (n : ℕ) : rad n ≤ K := by
  have h := (rad_bound n).2.trans (mul_le_mul_of_nonneg_left
    (pow_le_one₀ small.1.le small.2.le (n:=n)) kpos.le)
  rw [mul_one] at h
  exact_mod_cast h

theorem baseG_bound (i : Row) (p : Pt) :
    0 ≤ baseG i p ∧ (baseG i p:ℝ) ≤ gainAt i (some p) * K := by
  constructor
  · exact Int.ediv_nonneg (mul_nonneg (Int.natCast_nonneg _) (rad_bound _).1) Kp.le
  unfold baseG
  apply le_of_mul_le_mul_right _ kpos
  refine (divNat _ _ Kp).trans ?_
  rw [Int.cast_mul,Int.cast_natCast]
  refine (mul_le_mul_of_nonneg_left (rad_bound _).2 (Nat.cast_nonneg _)).trans ?_
  rw [gainAt,Gain.alpha,Gain.weight,Gain.decay,K,Int.cast_pow,Int.cast_ofNat]
  apply le_of_eq
  ring

theorem ap_eq (i : Row) (p : Pt) (f : Atm → ℝ) :
    ap i (some p) f = prob (key i p.1 p.2)
      (fun q ↦ f (some (slide (max p.1 i.h) q))) := by
  rcases p with ⟨x,s⟩
  rw [act_row]
  rfl

theorem prob_mul (t : ℕ) (f : Pt → ℝ) (c : ℝ) :
    prob t (fun q ↦ f q * c) = prob t f * c := by
  unfold prob
  rw [mul_comm,← act_mul]
  exact act_congr _ (fun a _ ↦ mul_comm (f a.2) c)

theorem via_bound (i : Row) (p : Pt) (f : Pt → ℤ) (g : Atm → ℝ)
    (bound : ∀ q, 0 ≤ f q ∧ (f q:ℝ) ≤ g (some q) * K) :
    0 ≤ via i p f ∧ (via i p f:ℝ) ≤ ap i (some p) g * K := by
  constructor
  · exact Int.ediv_nonneg (cost_nonneg _ fun q _ ↦ (bound _).1) Kp.le
  apply le_of_mul_le_mul_right _ kpos
  rw [ap_eq,← prob_mul]
  refine (divNat _ _ Kp).trans (weighted ?_)
  intro v _
  have h := bound (slide (max p.1 i.h) v.2)
  exact ⟨h.2,le_trans (by exact_mod_cast h.1) h.2⟩

theorem bonus_bound (i j : Row) (p : Pt) :
    0 ≤ bonus i j p ∧ (bonus i j p:ℝ) ≤
        (gainAt i (some p) + ap i (some p) (gainAt j))*K := by
  have h := via_bound i p _ _ (baseG_bound j)
  have g := baseG_bound i p
  exact ⟨add_nonneg g.1 h.1,by rw [bonus,Int.cast_add,add_mul]; exact add_le_add g.2 h.2⟩

theorem bill_bound (l i j : Row) (p : Pt) :
    0 ≤ bill l i j p ∧ (bill l i j p:ℝ) ≤ total l i j (some p) * A * fee := by
  have h := via_bound l p (bonus i j) (fun y ↦ gainAt i y + ap i y (gainAt j)) (bonus_bound i j)
  have g := baseG_bound l p
  refine ⟨Int.ediv_nonneg (add_nonneg g.1 h.1) (by decide),?_⟩
  apply le_of_mul_le_mul_right _ (by norm_num : (0:ℝ) < ((2048:ℤ):ℝ))
  refine (divNat _ _ (by decide : (0:ℤ)<2048)).trans ?_
  rw [Int.cast_add]
  refine (add_le_add g.2 h.2).trans ?_
  rw [Gain.add,total,middleGain,Gain.next,fee,K,A]
  push_cast
  apply le_of_eq
  ring

end EdenTri.GridFee
#print axioms EdenTri.GridFee.via_bound
#print axioms EdenTri.GridFee.bill_bound
