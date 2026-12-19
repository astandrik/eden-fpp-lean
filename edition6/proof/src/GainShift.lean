import GainBound
import TrAllowance

noncomputable section
namespace EdenTri.Gain
open Paid Cash
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

def strongStep (u : Msk) (s : Fin 4) (p : Pt) (x : ℤ) : Prop :=
  lookup true (some (x,s)) (some p) + weight u p * decay x ≤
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
    have eq : weight u (y,t) = weight u (-12,t) := by
      unfold weight gain
      simp only [if_neg (show ¬ y ≥ 13 by omega),
        show (y+12).toNat = 0 by omega]
      rfl
    rw [e,eq]
    exact (add_le_add_left (after true y (-12) t _ l.le) _).trans h
  by_cases h : y ≤ 13
  · exact allStrong u s (y,t) (by change -12 ≤ y; omega) h x
  unfold strongStep
  have eq : weight u (y,t) = 0 := by simp [weight,gain,show y ≥ 13 by omega]
  rw [eq,zero_mul,add_zero]
  exact Cash.every_input _ _ _ _ _

def alpha (i : Row) : Atm → ℝ
  | none => 0
  | some p => weight (cls i) (p.1-i.h,p.2)

theorem nonneg (i : Row) (a : Atm) : 0 ≤ alpha i a := by
  cases a
  · exact le_rfl
  · exact wp _ _

def atHeight : Atm → ℝ
  | none => 0
  | some p => decay p.1

theorem shifted (i : Row) (p q : Pt) :
    lookup true (some p) (some q) + alpha i (some q) * decay (p.1-i.h) ≤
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

theorem globalStep (i : Row) (a b : Atm) :
    lookup true a b + atHeight a * (alpha i b * decay i.h) ≤
      act (G i b) (W a) + beta := by
  rcases a with _ | p
  · simpa only [atHeight,zero_mul,add_zero] using Cash.one i none b
  rcases b with _ | q
  · simpa only [alpha,zero_mul,mul_zero,add_zero] using Cash.one i (some p) none
  apply le_trans _ (shifted i p q)
  have h : decay p.1 * decay i.h ≤ decay (p.1-i.h) := by
    simpa only [sub_eq_add_neg,show decay (-i.h) = decay i.h from by simp [decay]] using
      decay_add p.1 (-i.h)
  change _ + decay p.1 * _ ≤ _
  apply add_le_add le_rfl
  rw [mul_left_comm]
  exact mul_le_mul_of_nonneg_left h (nonneg i (some q))

end EdenTri.Gain
#print axioms EdenTri.Gain.anyMark
#print axioms EdenTri.Gain.shifted
#print axioms EdenTri.Gain.globalStep
