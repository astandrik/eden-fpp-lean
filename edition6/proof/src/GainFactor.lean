import GainShift

/-! For each side only a lower height weight and three gains are needed.
This step does not approximate a signed price by a floating result. -/
noncomputable section
namespace EdenTri.Gain
open Paid Cash
set_option autoImplicit false
set_option maxHeartbeats 7500000
set_option maxRecDepth 20000

def gainAt (i : Row) (a : Atm) : ℝ := alpha i a * decay i.h

def ap (i : Row) (a : Atm) (f : Atm → ℝ) : ℝ := act (G i a) f

theorem add (i : Row) (a : Atm) (f g : Atm → ℝ) :
    ap i a (fun t ↦ f t + g t) = ap i a f + ap i a g := act_add _ f g

theorem mul (i : Row) (a : Atm) (f : Atm → ℝ) (z : ℝ) :
    ap i a (fun t ↦ z * f t) = z * ap i a f := act_mul _ z f

theorem times (i : Row) (a : Atm) (f : Atm → ℝ) (z : ℝ) :
    ap i a (fun t ↦ f t * z) = ap i a f * z := by
  simp only [mul_comm _ z,mul]

theorem const (i : Row) (a : Atm) (z : ℝ) :
    ap i a (fun _ ↦ z) = z := act_const growth i a z

theorem compare (i : Row) (a : Atm) {f g : Atm → ℝ} (h : ∀ t, f t ≤ g t) :
    ap i a f ≤ ap i a g := act_mono _ (growth.positive _ _) fun p ↦ h (some p)

theorem independent (i j : Row) (a b : Atm) (f : Two) :
    ap i a (fun t ↦ ap j b (f t)) = ap j b (fun w ↦ ap i a (fun t ↦ f t w)) :=
  Cash.transpose _ _ f

theorem gainAt_nonneg (i : Row) (a : Atm) : 0 ≤ gainAt i a :=
  mul_nonneg (nonneg i a) (dp0 _)

theorem pay (i l : Row) (a z : Atm) :
    ap l a (fun u ↦ W u z) + atHeight a * gainAt i z + atHeight z * gainAt l a ≤
    ap i z (W a) + 2 * beta := by
  have h : ap l a (W z) + ap l a (fun u ↦ W u z) = 1 := by
    rw [← add]
    have v : (fun u ↦ W z u + W u z) = fun _ ↦ (1:ℝ) :=
      funext fun u ↦ (profit false).symm _ _
    rw [v,const]
  have e := globalStep i a z
  have g := globalStep l z a
  unfold ap W gainAt at *
  linarith only [e,g,h,(profit true).symm a z]

theorem both_step (i j : Row) (x y : Atm) :
    1 + atHeight x * gainAt j y + atHeight y * gainAt i x ≤
      ap j y (W x) + ap i x (W y) + 2*beta := by
  have a := globalStep j x y
  have b := globalStep i y x
  unfold ap W gainAt
  linarith only [a,b,(profit true).symm x y]

def middleGain (l i : Row) (a : Atm) := ap l a (gainAt i)
def next (l i j : Row) (a : Atm) := ap l a (fun t ↦ ap i t (gainAt j))
def height1 (l : Row) (a : Atm) := ap l a atHeight
def height2 (l i : Row) (a : Atm) := ap l a (fun t ↦ ap i t atHeight)
def total (l i j : Row) (a : Atm) := gainAt l a + middleGain l i a + next l i j a

theorem ap_nonneg (i : Row) (a : Atm) (f : Atm → ℝ) (h : ∀ t, 0 ≤ f t) :
    0 ≤ ap i a f := (const i a 0).symm.le.trans (compare i a (f := fun _ ↦ 0) h)

theorem middleGain_pos (l i : Row) (a : Atm) : 0 ≤ middleGain l i a :=
  ap_nonneg l a _ (gainAt_nonneg _)
theorem next_pos (l i j : Row) (a : Atm) : 0 ≤ next l i j a :=
  ap_nonneg l a _ fun x ↦ ap_nonneg i x _ (gainAt_nonneg _)
theorem total_pos (l i j : Row) (a : Atm) : 0 ≤ total l i j a :=
  add_nonneg (add_nonneg (gainAt_nonneg _ _) (middleGain_pos _ _ _)) (next_pos _ _ _ _)

def middle (l j r : Row) (a b : Atm) :=
  ap r b (fun y ↦ ap l a (fun x ↦ ap j y (W x)))

theorem pass_once (i j l : Row) (a y : Atm) :
    ap l a (fun x ↦ ap j y (W x)) + atHeight a * ap j y (gainAt i) +
      ap j y atHeight * gainAt l a ≤
        ap j y (fun z ↦ ap i z (W a)) + 2*beta := by
  have h := compare j y
    (f := fun z ↦ ap l a (fun u ↦ W u z) + atHeight a * gainAt i z + atHeight z * gainAt l a)
    (g := fun z ↦ ap i z (W a) + 2*beta) (pay i l a)
  rw [add,add,mul,times,add,const] at h
  rw [independent _ _ _ _ W]
  exact h

theorem receive (i j l r : Row) (a b : Atm) :
    middle l j r a b + atHeight a * next r j i b +
      height2 r j b * gainAt l a ≤
    triple G i j (some r) b (W a) + 2*beta := by
  have h := compare r b
    (f := fun y ↦ ap l a (fun x ↦ ap j y (W x)) + atHeight a * ap j y (gainAt i) +
      ap j y atHeight * gainAt l a)
    (g := fun y ↦ ap j y (fun z ↦ ap i z (W a)) + 2*beta)
    (pass_once i j l a)
  rw [add,add,mul,times,add,const] at h
  exact h

theorem combine (i j l r : Row) (a b : Atm) :
    1 + height1 l a * middleGain r j b + height1 r b * middleGain l i a ≤
    middle l j r a b + middle r i l b a + 2*beta := by
  have h (y : Atm) : 1 + height1 l a * gainAt j y + atHeight y * middleGain l i a ≤
      ap l a (fun x ↦ ap j y (W x)) + ap l a (fun x ↦ ap i x (W y)) + 2*beta := by
    have c := compare l a
      (f := fun x ↦ 1 + atHeight x * gainAt j y + atHeight y * gainAt i x)
      (g := fun x ↦ ap j y (W x) + ap i x (W y) + 2*beta) (fun x ↦ both_step i j x y)
    rw [add,add,const,times,mul,add,add,const] at c
    exact c
  have p := compare r b
    (f := fun y ↦ 1 + height1 l a * gainAt j y + atHeight y * middleGain l i a)
    (g := fun y ↦ ap l a (fun x ↦ ap j y (W x)) + ap l a (fun x ↦ ap i x (W y)) + 2*beta)
    h
  rw [add,add,const,mul,times,add,add,const,independent r l b a (fun y x ↦ ap i x (W y))] at p
  exact p

structure Minor (l i : Row) (a : Atm) (B : ℝ) : Prop where
  head : B ≤ atHeight a
  first : B ≤ height1 l a
  second : B ≤ height2 l i a

theorem split (i j l r : Row) (a b : Atm) {P Q : ℝ} (left : Minor l i a P)
    (right : Minor r j b Q) :
    P * total r j i b + Q * total l i j a - 6*beta ≤
    allowance G W i j (some l) (some r) a b := by
  unfold total allowance
  linarith only [receive i j l r a b,receive j i r l b a,combine i j l r a b,
    mul_le_mul_of_nonneg_right left.head (next_pos r j i b),
    mul_le_mul_of_nonneg_right right.head (next_pos l i j a),
    mul_le_mul_of_nonneg_right left.first (middleGain_pos r j b),
    mul_le_mul_of_nonneg_right right.first (middleGain_pos l i a),
    mul_le_mul_of_nonneg_right left.second (gainAt_nonneg r b),
    mul_le_mul_of_nonneg_right right.second (gainAt_nonneg l a)]

end EdenTri.Gain
#check EdenTri.Gain.split
#print axioms EdenTri.Gain.split
