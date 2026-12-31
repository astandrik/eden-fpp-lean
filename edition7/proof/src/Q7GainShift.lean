import Q7GainBound
import Q7Wallet
import Q7ClipBase

noncomputable section
namespace EdenQuad.Gain
open Paid Cash
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

def strongStep (u : Msk) (s : Fin 4) (p : Pt) (x : ℤ) : Prop :=
  lookup true (some (x,s)) (some p) + rate u p * decay x ≤
      act (lift u 0 (some p)) (lookup false (some (x,s))) + beta

theorem east_gain (u : Msk) (s : Fin 4) (p : Pt) (h : p.1 ≤ 13)
    (x : ℤ) (hx : 50 ≤ x) (good : strongStep u s p x) : strongStep u s p (x+1) := by
  have step (k : Bool) (t : Pt) (ht : t.1 ≤ 22) (bound : t.1-x ≤ -stop k) :
      lookup k (some (x+1,s)) (some t) = rho * lookup k (some (x,s)) (some t) := by
    simp only [lookup]
    rw [show t.1-(x+1)=t.1-x-1 by omega,left_step _ _ _ _ bound,mul_comm]
  have e : act (lift u 0 (some p)) (lookup false (some (x+1,s))) =
      rho * act (lift u 0 (some p)) (lookup false (some (x,s))) := by
    rw [← act_mul]
    refine act_congr _ fun q hq ↦ ?_
    have q1 := (supported u p h q hq).2
    exact step false q.2 q1 (by change q.2.1-x ≤ -27; omega)
  unfold strongStep at *
  rw [e,step true p (by omega) (by change p.1-x ≤ -36; omega)]
  rw [show decay (x+1) = decay x * rho from by
    unfold decay
    rw [show (x+1).natAbs=x.natAbs+1 by omega,pow_succ]]
  linarith only [  mul_le_mul_of_nonneg_left good small.1.le,
    mul_le_of_le_one_left bp small.2.le]

theorem west_gain (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13)
    (x : ℤ) (hx : x ≤ -50) (good : strongStep u s p x) : strongStep u s p (x-1) := by
  have step (k : Bool) (t : Pt) (bound : stop k ≤ t.1-x) :
      lookup k (some (x-1,s)) (some t) = (1-rho) + rho * lookup k (some (x,s)) (some t) := by
    simp only [lookup]
    rw [show t.1-(x-1)=t.1-x+1 by omega]
    linarith only [right_step k s t.2 (t.1-x) bound]
  have e : act (lift u 0 (some p)) (lookup false (some (x-1,s))) =
      (1-rho)+rho*act (lift u 0 (some p)) (lookup false (some (x,s))) := by
    refine Eq.trans (act_congr _ (g := fun a ↦ (1-rho)+rho*lookup false (some (x,s)) a) ?_) ?_
    · intro q hq
      have q1 := (supported u p h q hq).1
      exact step false q.2 (by change 27 ≤ q.2.1-x; omega)
    rw [act_add,const_lift,act_mul]
  unfold strongStep at *
  rw [e,step true p (by change 36 ≤ p.1-x; omega)]
  rw [show decay (x-1) = decay x * rho from by
    unfold decay
    rw [show (x-1).natAbs=x.natAbs+1 by omega,pow_succ]]
  linarith only [mul_le_mul_of_nonneg_left good small.1.le,
    mul_le_of_le_one_left bp small.2.le]

theorem allStrong (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1)
    (h : p.1 ≤ 13) (x : ℤ) : strongStep u s p x := by
  by_cases hi : 50 < x
  · have q (n : ℕ) : strongStep u s p (50+n) := by
      induction n with
      | zero => exact quote_eq u s p l h _ (by omega) (by omega)
      | succ k ih =>
        rw [Nat.cast_succ,← add_assoc]
        exact east_gain u s p h _ (by omega) ih
    simpa only [show (50:ℤ)+((x-50).toNat:ℤ)=x by omega] using q (x-50).toNat
  by_cases lo : x < -50
  · have q (n : ℕ) : strongStep u s p (-50-n) := by
      induction n with
      | zero => exact quote_eq u s p l h _ (by omega) (by omega)
      | succ k ih =>
        rw [Nat.cast_succ,← sub_sub]
        exact west_gain u s p l h _ (by omega) ih
    simpa only [show (-50:ℤ)-((-50-x).toNat:ℤ)=x by omega] using q (-50-x).toNat
  exact quote_eq u s p l h _ (by omega) (by omega)

theorem anyMark (u : Msk) (s t : Fin 4) (x y : ℤ) : strongStep u s (y,t) x := by
  by_cases l : y < -12
  · have h := allStrong u s (-12,t) le_rfl (by norm_num) x
    have e : lift u 0 (some (y,t)) = lift u 0 (some (-12,t)) := by
      rw [lift,lift,raw01_zero,raw01_zero,table01,if_pos (by omega),table01,if_pos (by decide)]
    unfold strongStep at *
    have eq : rate u (y,t) = rate u (-12,t) := by
      unfold rate weight gain deduction cutAmt
      simp only [if_neg (show ¬ y ≥ 13 by omega),
        show (y+12).toNat = 0 by omega, show y ≠ 6 by omega, show ¬ 7 ≤ y by omega]
      rfl
    rw [e,eq]
    exact (add_le_add_left (after true y (-12) t _ l.le) _).trans h
  by_cases h : y ≤ 13
  · exact allStrong u s (y,t) (by change -12 ≤ y; omega) h x
  have z := allStrong u s (13,t) (by norm_num) le_rfl (x-(y-13))
  have eq : lift u 0 (some (y,t)) = weights01
      (shiftRow01 (y-13) (table01 u (some (13,t)))) := by
    rw [lift,raw01_zero,Join.table_free _ _ _ (by omega), Join.table_free _ _ _ (by omega),
      shiftRow01_add,sub_add_cancel]
  have e : shiftAtm01 (y-13) (some (x-(y-13),s)) = some (x,s) := by
    simp [shiftAtm01]
  have q : shiftAtm01 (y-13) (some (13,t)) = some (y,t) := by simp [shiftAtm01]
  unfold strongStep at *
  have hy : rate u (y,t) = 0 := by simp [rate,weight,gain,deduction,cutAmt,show 13 ≤ y by omega,show y ≠ 6 by omega,show ¬ y ≤ 12 by omega]
  have hu : rate u (13,t) = 0 := by norm_num [rate,weight,gain,deduction,cutAmt]
  rw [hy,zero_mul,add_zero]
  rw [hu,zero_mul,add_zero] at z
  rw [lift,raw01_zero] at z
  rw [eq,act_shiftRow01]
  have p : (fun a ↦ lookup false (some (x,s)) (shiftAtm01 (y-13) a)) =
      lookup false (some (x-(y-13),s)) := by
    funext a
    simpa only [e] using translation false (y-13) (some (x-(y-13),s)) a
  rw [p]
  exact (show lookup true (some (x,s)) (some (y,t)) =
      lookup true (some (x-(y-13),s)) (some (13,t)) from by
    simpa only [e,q] using translation true (y-13) (some (x-(y-13),s)) (some (13,t))).trans_le z

def alpha (i : Row) : Atm → ℝ
  | none => weight (cls i) (-12,0)
  | some p => weight (cls i) (p.1-i.h,p.2)

theorem nonneg (i : Row) (a : Atm) : 0 ≤ alpha i a := by
  cases a
  · exact wp _ _
  · exact wp _ _

def atHeight : Atm → ℝ
  | none => 0
  | some p => decay p.1

theorem shifted (i : Row) (p q : Pt) :
    lookup true (some p) (some q) + rate (cls i) (q.1-i.h,q.2) * decay (p.1-i.h) ≤
        act (G i (some q)) (W (some p)) + beta := by
  rcases p with ⟨x,s⟩
  rcases q with ⟨y,t⟩
  have h := anyMark (cls i) s t (x-i.h) (y-i.h)
  unfold strongStep at h
  have hx : shiftAtm01 (-i.h) (some (x,s)) = some (x-i.h,s) := by
    simp [shiftAtm01,sub_eq_neg_add]
  have hy : shiftAtm01 (-i.h) (some (y,t)) = some (y-i.h,t) := by
    simp [shiftAtm01,sub_eq_neg_add]
  rw [← hx,← hy,translation,lift,raw01_zero] at h
  rw [G,lift,raw01,act_shiftRow01]
  have p : (fun a ↦ W (some (x,s)) (shiftAtm01 i.h a)) =
      lookup false (shiftAtm01 (-i.h) (some (x,s))) := by
    funext a
    have eq := translation false i.h (shiftAtm01 (-i.h) (some (x,s))) a
    rw [shiftAtm01_add,add_neg_cancel,shiftAtm01_zero] at eq
    exact eq
  rw [p]
  exact h

theorem decay_add (x y : ℤ) : decay x * decay y ≤ decay (x+y) := by
  rw [decay,decay,decay,← pow_add]
  exact pow_le_pow_of_le_one small.1.le small.2.le (by omega)

def height (i : Row) : Atm → ℝ
  | none => 0
  | some p => decay (p.1-i.h)

def adjustment (i : Row) : Atm → ℝ
  | none => 0
  | some p => deduction (p.1-i.h)

def corr (i : Row) (a b : Atm) := height i a * adjustment i b

abbrev charge := Wallet.applied G W (lookup true) corr

theorem height_nonneg (i : Row) (a : Atm) : 0 ≤ height i a := by
  cases a
  · exact le_rfl
  · exact dp0 _

theorem ordinary (i : Row) (a b : Pt) :
    height i (some a) * alpha i (some b) ≤ charge i (some a) (some b) := by
  have h := shifted i a b
  simp only [height,alpha,charge,Wallet.applied,corr,adjustment,rate,beta] at h ⊢
  linarith only [h]

theorem native_blank (i : Row) (a : Pt) :
    height i (some a) * alpha i none ≤ charge i (some a) none := by
  let p : Pt := (i.h-12,0)
  have h := ordinary i a p
  have lo := (profit true).bounds (some a) (some p)
  have ep : alpha i (some p) = alpha i none := by
    simp only [alpha,p,show i.h-12-i.h = -12 by omega]
  have en : corr i (some a) (some p) = 0 := by
    norm_num [corr,adjustment,p,show i.h-12-i.h = -12 by omega,deduction,cutAmt]
  have ne : corr i (some a) none = 0 := by simp [corr,adjustment]
  unfold charge Wallet.applied at h ⊢
  rw [ep,en,Clip.G_low i _ _ le_rfl] at h
  rw [ne,show lookup true (some a) none = 0 from rfl]
  linarith only [h,lo.1]

theorem income (i : Row) (a b : Atm) :
    height i a * alpha i b ≤ charge i a b := by
  rcases a with _|p
  · have e : act (G i b) (W none) = 1 := by
      rw [← act_const growth i b 1]
      exact act_congr _ (fun _ _ ↦ rfl)
    simp only [charge,Wallet.applied,corr,height,zero_mul,e]
    linarith only [((profit true).bounds none b).2]
  cases b
  · exact native_blank i p
  · exact ordinary i p _

theorem charge_nonneg (i : Row) (a b : Atm) : 0 ≤ charge i a b :=
  (mul_nonneg (height_nonneg i a) (nonneg i b)).trans (income i a b)

theorem globalStep (i : Row) (a b : Atm) :
    atHeight a * (alpha i b * decay i.h) ≤ charge i a b := by
  refine le_trans ?_ (income i a b)
  rcases a with _|p
  · simp [atHeight,height]
  have h : decay p.1 * decay i.h ≤ decay (p.1-i.h) := by
    simpa only [sub_eq_add_neg,show decay (-i.h) = decay i.h from by simp [decay]] using
      decay_add p.1 (-i.h)
  change decay p.1 * _ ≤ decay (p.1-i.h) * _
  rw [mul_comm (alpha i b),← mul_assoc]
  exact mul_le_mul_of_nonneg_right h (nonneg i b)

end EdenQuad.Gain
#print axioms EdenQuad.Gain.anyMark
#print axioms EdenQuad.Gain.shifted
#print axioms EdenQuad.Gain.income
#print axioms EdenQuad.Gain.globalStep
#print axioms EdenQuad.Gain.charge_nonneg
