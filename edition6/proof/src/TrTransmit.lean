import TrCashVector
import TriStep

/-! Extend every checked probe to arbitrary translations on the two sides.
The first table is the transferred charge. The second is only a common
lower comparison for the two orientations. -/
noncomputable section
namespace EdenTri.Cash
open Paid
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

theorem translation (k : Bool) (i : ℤ) (a b : Atm) :
    lookup k (shiftAtm01 i a) (shiftAtm01 i b) = lookup k a b := by
  rcases a with _|⟨a,s⟩ <;> rcases b with _|⟨b,t⟩ <;>
    simp [lookup,shiftAtm01]

theorem after (k : Bool) (x y : ℤ) (t : Fin 4) (b : Atm) (h : x ≤ y) :
    lookup k b (some (x,t)) ≤ lookup k b (some (y,t)) := by
  linarith only [(profit k).symm (some (x,t)) b,(profit k).symm (some (y,t)) b,
    before k x y t b h]

theorem const_lift (u : Msk) (a : Atm) (c : ℝ) :
    act (lift u 0 a) (fun _ ↦ c) = c := by
  have e : cls ⟨0,u.val⟩ = u := by fin_cases u <;> rfl
  simpa only [G,e] using act_const growth ⟨0,u.val⟩ a c

theorem supported (u : Msk) (p : Pt) (h : p.1 ≤ 13)
    (q : ℝ × Pt) (hq : q ∈ lift u 0 (some p)) : -2 ≤ q.2.1 ∧ q.2.1 ≤ 22 := by
  rw [lift,raw01_zero] at hq
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hq
  exact span u p h v hv

def transfer (u : Msk) (s : Fin 4) (p : Pt) (x : ℤ) : Prop :=
  lookup true (some (x,s)) (some p) ≤
      act (lift u 0 (some p)) (lookup false (some (x,s))) + beta

theorem east (u : Msk) (s : Fin 4) (p : Pt) (h : p.1 ≤ 13)
    (x : ℤ) (hx : 50 ≤ x) (good : transfer u s p x) : transfer u s p (x+1) := by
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
  unfold transfer at *
  rw [e,step true p (by omega) (by change p.1-x ≤ -36; omega)]
  linarith only [mul_le_mul_of_nonneg_left good small.1.le,
    mul_le_of_le_one_left bp small.2.le]

theorem west (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13)
    (x : ℤ) (hx : x ≤ -50) (good : transfer u s p x) : transfer u s p (x-1) := by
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
  unfold transfer at *
  rw [e,step true p (by change 36 ≤ p.1-x; omega)]
  linarith only [mul_le_mul_of_nonneg_left good small.1.le,
    mul_le_of_le_one_left bp small.2.le]

theorem all_probes (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1)
    (h : p.1 ≤ 13) (x : ℤ) : transfer u s p x := by
  by_cases hi : 50 < x
  · have q (n : ℕ) : transfer u s p (50+n) := by
      induction n with
      | zero => exact at_probe u s p l h _ (by omega) (by omega)
      | succ k ih =>
        rw [Nat.cast_succ,← add_assoc]
        exact east u s p h _ (by omega) ih
    simpa only [show (50:ℤ)+((x-50).toNat:ℤ)=x by omega] using q (x-50).toNat
  by_cases lo : x < -50
  · have q (n : ℕ) : transfer u s p (-50-n) := by
      induction n with
      | zero => exact at_probe u s p l h _ (by omega) (by omega)
      | succ k ih =>
        rw [Nat.cast_succ,← sub_sub]
        exact west u s p l h _ (by omega) ih
    simpa only [show (-50:ℤ)-((-50-x).toNat:ℤ)=x by omega] using q (-50-x).toNat
  exact at_probe u s p l h _ (by omega) (by omega)

theorem every_input (u : Msk) (s t : Fin 4) (x y : ℤ) : transfer u s (y,t) x := by
  by_cases l : y < -12
  · have h := all_probes u s (-12,t) le_rfl (by norm_num) x
    have e : lift u 0 (some (y,t)) = lift u 0 (some (-12,t)) := by
      rw [lift,lift,raw01_zero,raw01_zero,table01,if_pos (by omega),table01,if_pos (by decide)]
    unfold transfer at *
    rw [e]
    exact (after true y (-12) t _ l.le).trans h
  by_cases h : y ≤ 13
  · exact all_probes u s (y,t) (by change -12 ≤ y; omega) h x
  have z := all_probes u s (13,t) (by norm_num) le_rfl (x-(y-13))
  have eq : lift u 0 (some (y,t)) = weights01
      (shiftRow01 (y-13) (table01 u (some (13,t)))) := by
    rw [lift,raw01_zero,Join.table_free _ _ _ (by omega), Join.table_free _ _ _ (by omega),
      shiftRow01_add,sub_add_cancel]
  have e : shiftAtm01 (y-13) (some (x-(y-13),s)) = some (x,s) := by
    simp [shiftAtm01]
  have q : shiftAtm01 (y-13) (some (13,t)) = some (y,t) := by simp [shiftAtm01]
  unfold transfer at *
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

theorem here (u : Msk) (a b : Atm) :
    lookup true a b ≤ act (lift u 0 b) (lookup false a) + beta := by
  rcases a with _ | ⟨x,s⟩
  · have h : act (lift u 0 b) (lookup false none) = 1 := by
      refine (act_congr _ (g := fun _ ↦ 1) (fun _ _ ↦ rfl)).trans (const_lift u b _)
    rw [h]
    exact ((profit true).bounds _ _).2.trans (le_add_of_nonneg_right bp)
  rcases b with _ | ⟨y,t⟩
  · have pos : ∀ p ∈ lift u 0 none, 0 ≤ p.1 := by
      have e : cls ⟨0,u.val⟩ = u := by fin_cases u <;> rfl
      simpa only [G,e] using growth.positive ⟨0,u.val⟩ none
    have z := act_mono _ pos (f := fun _ ↦ 0) (g := lookup false (some (x,s)))
      (fun _ ↦ ((profit _).bounds _ _).1)
    rw [const_lift] at z
    exact add_nonneg z bp
  exact every_input u s t x y

theorem one (i : Row) (a b : Atm) :
    lookup true a b ≤ act (G i b) (lookup false a) + beta := by
  have h := here (cls i) (shiftAtm01 (-i.h) a) (shiftAtm01 (-i.h) b)
  rw [translation,lift,raw01_zero] at h
  rw [G,lift,raw01,act_shiftRow01]
  have p : (fun t ↦ lookup false a (shiftAtm01 i.h t)) =
      lookup false (shiftAtm01 (-i.h) a) := by
    funext t
    have z := translation false i.h (shiftAtm01 (-i.h) a) t
    rw [shiftAtm01_add, add_neg_cancel,shiftAtm01_zero] at z
    exact z
  rw [p]
  exact h

end EdenTri.Cash
#print axioms EdenTri.Cash.one
