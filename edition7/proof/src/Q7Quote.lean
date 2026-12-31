import Q7Six
import Q7GainFactor
import Q7ClipShift

/-! A direct decomposition of the total signed allowance at fixed exterior
messages. Reversal exchanges the two orientations, and vertical translations
keep all six payments unchanged. -/
noncomputable section
namespace EdenQuad.Clip
open Paid Cash Gain
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

abbrev bill := Wallet.six G charge

theorem bill_nonneg (i j : Row) (l r : Option Row) (a b : Atm) :
    0 ≤ bill i j l r a b :=
  Wallet.six_nonneg growth charge_nonneg _ _ _ _ _ _

theorem side_none {i : Row} {l : Option Row} {a : Atm} (h : SideOK i l a) :
    l = none → a = none := by rintro rfl; exact h

theorem split_bill {i j : Row} {l r : Option Row} {a b : Atm} (ok : PairOK i j l r a b) :
    bill i j l r a b = allowance G W i j l r a b + Wallet.six G corr i j l r a b :=
  Wallet.six_eq growth (profit false) (profit true) (fun _ ↦ rfl) (fun _ ↦ rfl)
    corr i j l r a b (side_none ok.lSide) (side_none ok.rSide)

theorem charge_shift (s : ℤ) (i : Row) (a b : Atm) :
    charge (shift s i) (shiftAtm01 s a) (shiftAtm01 s b) = charge i a b := by
  have h1 : height (shift s i) (shiftAtm01 s a) = height i a := by
    cases a <;> simp [height,shiftAtm01,shift]
  have h2 : adjustment (shift s i) (shiftAtm01 s b) = adjustment i b := by
    cases b <;> simp [adjustment,shiftAtm01,shift]
  simp only [charge,Wallet.applied,corr,h1,h2,W,act_shift,translation]

theorem outside_shift (s : ℤ) (l : Option Row) (a b : Atm) :
    Wallet.outside charge (shiftExt s l) (shiftAtm01 s a) (shiftAtm01 s b) =
      Wallet.outside charge l a b := by
  cases l
  · rfl
  · exact charge_shift _ _ _ _

theorem bill_shift (s : ℤ) (i j : Row) (l r : Option Row) (a b : Atm) :
    bill (shift s i) (shift s j) (shiftExt s l) (shiftExt s r)
      (shiftAtm01 s a) (shiftAtm01 s b) = bill i j l r a b := by
  simp only [bill,Wallet.six,Wallet.side,pass_shift,act_shift,charge_shift,outside_shift]

theorem bill_flip (i j : Row) (l r : Option Row) (a b : Atm) :
    bill i j l r a b = bill j i r l b a := add_comm _ _

theorem pass_add (l : Option Row) (a : Atm) (f g : Atm → ℝ) :
    pass G l a (fun p ↦ f p + g p) = pass G l a f + pass G l a g := by
  cases l
  · rfl
  · exact act_add _ _ _

theorem pass_sub (l : Option Row) (a : Atm) (f g : Atm → ℝ) :
    pass G l a (fun p ↦ f p - g p) = pass G l a f - pass G l a g := by
  cases l
  · rfl
  · exact act_sub _ _ _

theorem pass_times (l : Option Row) (a : Atm) (f : Atm → ℝ) (c : ℝ) :
    pass G l a (fun p ↦ c * f p) = c * pass G l a f := by
  cases l
  · rfl
  · exact act_mul _ _ _

theorem pass_const (l : Option Row) (a : Atm) (c : ℝ) :
    pass G l a (fun _ ↦ c) = c := by
  cases l
  · rfl
  · exact act_const growth _ _ _

theorem pass_exchange (l r : Option Row) (a b : Atm) (f : Two) :
    pass G l a (fun x ↦ pass G r b (f x)) =
      pass G r b (fun y ↦ pass G l a (fun x ↦ f x y)) := by
  cases l <;> cases r <;> first | rfl | exact Cash.transpose _ _ _

def toll (i : Row) (l : Option Row) (a u : Atm) :=
  act (G i u) (W a) + corr i a u + Wallet.outside corr l u a

def strip (i j : Row) (l : Option Row) (a x : Atm) :=
  act (G j x) (toll i l a) +
    pass G l a (fun y ↦ corr i x y + corr j y x)

def tailFee (i j : Row) (r : Option Row) (b y : Atm) :=
  act (G i y) (toll j r b)

theorem bill_formula {i j : Row} {l r : Option Row} {a b : Atm}
    (ok : PairOK i j l r a b) :
    bill i j l r a b + 1 =
      pass G r b (strip i j l a) + pass G l a (tailFee i j r b) := by
  rw [split_bill ok]
  unfold strip tailFee toll allowance triple Wallet.six Wallet.side
  simp only [pass_add,act_add]
  rw [pass_exchange l r a b (corr j)]
  ring

end EdenQuad.Clip
#print axioms EdenQuad.Clip.bill_formula
#print axioms EdenQuad.Clip.bill_shift
