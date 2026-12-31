import Q7ClipBase

/-! Translation, orientation and normalization of the charged contacts. -/
noncomputable section
namespace EdenQuad.Clip
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 4000000

def ShiftProfit (W : Two) : Prop :=
  ∀ (s : ℤ) (a b : Atm), W (shiftAtm01 s a) (shiftAtm01 s b) = W a b

theorem act_sub (w : Weights) (f g : Atm → ℝ) :
    act w (fun a ↦ f a - g a) = act w f - act w g := by
  have e : (fun a ↦ f a - g a) = fun a ↦ f a + (-1) * g a := by
    funext a
    ring
  rw [e,act_add,act_mul]
  ring

theorem act_flip (w q : Weights) (f : Two) :
    act w (fun a ↦ act q (f a)) = act q (fun b ↦ act w (fun a ↦ f a b)) := by
  induction w with
  | nil => simp [act]
  | cons p w ih =>
    have cons (h : Atm → ℝ) :
        act (p::w) h = p.1 * h (some p.2) + act w h := by simp [act]
    simp only [cons,act_add,act_mul,ih]

theorem j_shift (s : ℤ) (a b : Atm) :
    j01 (shiftAtm01 s a) (shiftAtm01 s b) = j01 a b := by
  rcases a with _ | ⟨x,j⟩ <;> rcases b with _ | ⟨y,k⟩ <;>
    simp [j01,fluxInt01,shiftAtm01]

theorem slot_shift (s i : ℤ) (a : Atm) :
    slot01 (s+i) (shiftAtm01 s a) = slot01 i a := by
  rcases a with _ | ⟨x,j⟩ <;> simp [slot01,shiftAtm01]

theorem s_shift (s : ℤ) (i : Row) (a b : Atm) :
    s01 (shift s i) (shiftAtm01 s a) (shiftAtm01 s b) = s01 i a b := by
  simp only [s01,correction01,shift,slot_shift]
  rfl

theorem edge_shift (s : ℤ) (i : Row) (a b : Atm) :
    edge01 (shift s i) (shiftAtm01 s a) (shiftAtm01 s b) = edge01 i a b := by
  simp only [edge01,shift_east,inc_shift,s_shift,act_shift,j_shift]

theorem front_shift (s : ℤ) (i j : Row) :
    frontPay (shift s i) (shift s j) = frontPay i j := by
  simp [frontPay,shift,add_assoc]

theorem back_shift (s : ℤ) (i j : Row) :
    backPay (shift s i) (shift s j) = backPay i j := by
  simp [backPay,shift,add_assoc]

theorem vertical_shift (s : ℤ) (i j : Row) (a b : Atm) :
    vertical (shift s i) (shift s j)
      (fun k ↦ inc G join01 (shift s i) k (shiftAtm01 s a) (shiftAtm01 s b)) =
    vertical i j (fun k ↦ inc G join01 i k a b) := by
  rw [vertical,vertical,front_shift,back_shift,
    show repaired (shift s i) = shift s (repaired i) from rfl,
    show (⟨(shift s i).h,1⟩ : Row) = shift s ⟨i.h,1⟩ from rfl,
    inc_shift,inc_shift]
  congr 2
  symm
  apply sum_bij (fun k _ ↦ s+k)
  · intro k hk
    simpa [shift] using hk
  · intro x _ y _ he
    exact add_left_cancel he
  · intro x hx
    refine ⟨x-s, ?_, by omega⟩
    simp only [mem_Ioc,shift] at *
    omega
  · intro x _
    simp only [shift_presence,shift_rise,inc_shift]

theorem part_shift (s : ℤ) (i j : Row) (a b : Atm) :
    part G join01 edge01 (shift s i) (shift s j) (shiftAtm01 s a) (shiftAtm01 s b) =
      part G join01 edge01 i j a b := by
  simp only [part,act_shift,edge_shift,vertical_shift]

theorem contact_shift (s : ℤ) (i j : Row) (a b : Atm) :
    contact G join01 edge01 (shift s i) (shift s j) (shiftAtm01 s a) (shiftAtm01 s b) =
      contact G join01 edge01 i j a b := by
  simp only [contact,part_shift]

theorem pairValue_shift (s : ℤ) (i j : Row) (l r : Option Row) (a b : Atm) :
    pairValue G join01 edge01 (shift s i) (shift s j) (shiftExt s l) (shiftExt s r)
      (shiftAtm01 s a) (shiftAtm01 s b) =
    pairValue G join01 edge01 i j l r a b := by
  simp only [pairValue,pass_shift,contact_shift]

theorem edgeValue_shift (s : ℤ) (i : Row) (l : Option Row) (a : Atm) :
    edgeValue G edge01 (shift s i) (shiftExt s l) (shiftAtm01 s a) =
      edgeValue G edge01 i l a := by
  unfold edgeValue
  rw [pass_shift]
  exact congrArg (pass G l a) (funext fun x ↦ edge_shift s i x none)

theorem pairValue_flip (i j : Row) (l r : Option Row) (a b : Atm) :
    pairValue G join01 edge01 i j l r a b = pairValue G join01 edge01 j i r l b a := by
  have flip : contact G join01 edge01 i j =
      fun x y ↦ contact G join01 edge01 j i y x :=
    funext (fun x ↦ funext (fun y ↦ add_comm _ _))
  unfold pairValue
  rw [flip]
  cases l <;> cases r <;> first | rfl | exact (act_flip _ _ _).symm

theorem triple_shift (s : ℤ) (i j : Row) (r : Option Row) (b : Atm) (f : Atm → ℝ) :
    triple G (shift s i) (shift s j) (shiftExt s r) (shiftAtm01 s b) f =
      triple G i j r b (fun x ↦ f (shiftAtm01 s x)) := by
  simp only [triple,pass_shift,act_shift]

theorem allowance_shift {W : Two} (hw : ShiftProfit W)
    (s : ℤ) (i j : Row) (l r : Option Row) (a b : Atm) :
    allowance G W (shift s i) (shift s j) (shiftExt s l) (shiftExt s r)
      (shiftAtm01 s a) (shiftAtm01 s b) = allowance G W i j l r a b := by
  unfold ShiftProfit at hw
  simp only [allowance,triple_shift,hw]

theorem allowance_flip (W : Two) (i j : Row) (l r : Option Row) (a b : Atm) :
    allowance G W i j l r a b = allowance G W j i r l b a := by
  rw [allowance,allowance,add_comm]

end EdenQuad.Clip
#print axioms EdenQuad.Clip.contact_shift
#print axioms EdenQuad.Clip.edgeValue_shift
#print axioms EdenQuad.Clip.pairValue_shift
#print axioms EdenQuad.Clip.pairValue_flip
#print axioms EdenQuad.Clip.allowance_shift
