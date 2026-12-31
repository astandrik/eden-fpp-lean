import Q7GainShift

/-! For each side only a lower height weight and three gains are needed.
This step does not approximate a signed price by a floating result. -/
noncomputable section
namespace EdenQuad.Gain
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

structure Minor (l i : Row) (a : Atm) (B : ℝ) : Prop where
  head : B ≤ atHeight a
  first : B ≤ height1 l a
  second : B ≤ height2 l i a

theorem side_lower (i j l r : Row) (a b : Atm) :
    atHeight a * next r j i b + height2 r j b * gainAt l a +
      height1 r b * middleGain l i a ≤ Wallet.side G charge i j (some l) (some r) a b := by
  have inner (x : Atm) :
      ap j x (fun u ↦ atHeight a * gainAt i u + atHeight u * gainAt l a) +
      ap l a (fun y ↦ atHeight x * gainAt i y) ≤
      ap j x (fun u ↦ charge i a u + charge l u a) + ap l a (fun y ↦ charge i x y) :=
    add_le_add (compare j x fun u ↦ add_le_add (globalStep i a u) (globalStep l u a))
      (compare l a fun y ↦ globalStep i x y)
  have h := compare r b
    (f := fun x ↦ ap j x (fun u ↦ atHeight a * gainAt i u + atHeight u * gainAt l a) +
      ap l a (fun y ↦ atHeight x * gainAt i y))
    (g := fun x ↦ ap j x (fun u ↦ charge i a u + charge l u a) + ap l a (fun y ↦ charge i x y)) inner
  simp only [add,mul,times] at h
  simp only [Wallet.side,Wallet.outside,pass,act_add]
  exact h

theorem split (i j l r : Row) (a b : Atm) {P Q : ℝ} (left : Minor l i a P)
    (right : Minor r j b Q) :
    P * total r j i b + Q * total l i j a ≤
    Wallet.six G charge i j (some l) (some r) a b := by
  unfold total Wallet.six
  linarith only [side_lower i j l r a b,side_lower j i r l b a,
    mul_le_mul_of_nonneg_right left.head (next_pos r j i b),
    mul_le_mul_of_nonneg_right right.head (next_pos l i j a),
    mul_le_mul_of_nonneg_right left.first (middleGain_pos r j b),
    mul_le_mul_of_nonneg_right right.first (middleGain_pos l i a),
    mul_le_mul_of_nonneg_right left.second (gainAt_nonneg r b),
    mul_le_mul_of_nonneg_right right.second (gainAt_nonneg l a)]

end EdenQuad.Gain
#check EdenQuad.Gain.split
#print axioms EdenQuad.Gain.split
