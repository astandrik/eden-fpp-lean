import Q7TiltDec

/-! The original price identity is unchanged. Raise the receiver's weight
    only after the gain at each of the 416 labels has been reduced.
    At distance 50 the multiplicative correction is already constant. -/
noncomputable section
namespace EdenQuad.Tilt
open Paid Cash
open Gain (cutAmt deduction adjustment corr charge)
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

theorem east_const (x : ℤ) (hx : 50 ≤ x) :
    Adapt.shape78 x = 1034/1000 := by
  unfold Adapt.shape78; split_ifs <;> first | omega | rfl

theorem west_const (x : ℤ) (hx : x ≤ -50) :
    Adapt.shape78 x = 1073/1000 := by
  unfold Adapt.shape78
  rw [if_pos (by omega)]

def strongStep (u : Msk) (s : Fin 4) (p : Pt) (x : ℤ) : Prop :=
  lookup true (some (x,s)) (some p) + rate u p x * Gain.decay x ≤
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
  have eq : rate u p (x+1) = rate u p x := by
    rw [rate,rate,east_const x hx,east_const (x+1) (by omega)]
  rw [eq,show Gain.decay (x+1) = Gain.decay x * rho from by
    unfold Gain.decay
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
  have eq : rate u p (x-1) = rate u p x := by
    rw [rate,rate,west_const x hx,west_const (x-1) (by omega)]
  rw [eq,show Gain.decay (x-1) = Gain.decay x * rho from by
    unfold Gain.decay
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
    have eq : rate u (y,t) x = rate u (-12,t) x := by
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
  have hy : rate u (y,t) x = 0 := by simp [rate,weight,gain,deduction,cutAmt,show 13 ≤ y by omega,show y ≠ 6 by omega,show ¬ y ≤ 12 by omega]
  have hu : rate u (13,t) (x-(y-13)) = 0 := by norm_num [rate,weight,gain,deduction,cutAmt]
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

theorem shifted (i : Row) (p q : Pt) :
    lookup true (some p) (some q) + rate (cls i) (q.1-i.h,q.2) (p.1-i.h) * Gain.decay (p.1-i.h) ≤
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

theorem ordinary (i : Row) (a b : Pt) :
    height i (some a) * alpha i (some b) ≤ charge i (some a) (some b) := by
  have h := shifted i a b
  simp only [height,Gain.height,decay,Adapt.h,alpha,charge,Wallet.applied,corr,adjustment,rate,beta] at h ⊢
  linarith only [h]

theorem native_blank (i : Row) (a : Pt) :
    height i (some a) * alpha i none ≤ charge i (some a) none := by
  let p : Pt := (i.h-12,0)
  have h := ordinary i a p
  have lo := (Cash.profit true).bounds (some a) (some p)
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
    simp only [charge,Wallet.applied,corr,height,Gain.height,zero_mul,e]
    linarith only [((Cash.profit true).bounds none b).2]
  cases b
  · exact native_blank i p
  · exact ordinary i p _

theorem alpha_nonneg (i : Row) (a : Atm) : 0 ≤ alpha i a := by
  cases a <;> simp only [alpha,weight] <;> positivity

theorem decay_nonneg (x : ℤ) : 0 ≤ decay x :=
  mul_nonneg (zero_le_one.trans (Adapt.shape78_ok.one x)) (Gain.dp0 _)

def atHeight : Atm → ℝ
  | none => 0
  | some p => decay p.1

def gainAt (i : Row) (a : Atm) := alpha i a * Gain.decay i.h

theorem globalStep (i : Row) (a b : Atm) :
    atHeight a * gainAt i b ≤ charge i a b := by
  refine le_trans ?_ (income i a b)
  cases a with
  | none => simp [atHeight,height]
  | some p =>
    change decay p.1 * (alpha i b * Gain.decay i.h) ≤ decay (p.1-i.h)*alpha i b
    rw [mul_comm (alpha i b),← mul_assoc]
    exact mul_le_mul_of_nonneg_right (Adapt.shape78_shift p.1 i.h) (alpha_nonneg i b)

end EdenQuad.Tilt
#print axioms EdenQuad.Tilt.allStrong
#print axioms EdenQuad.Tilt.anyMark
#print axioms EdenQuad.Tilt.income
#print axioms EdenQuad.Tilt.globalStep
