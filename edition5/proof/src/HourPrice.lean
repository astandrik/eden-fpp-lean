import PriceSpreadWindow
import HourBudget
import HourChunk

/-! Same integer tests, with named one-sided projections and absolute row indices. -/
namespace EdenPrice.Lanes.HourPrice
set_option autoImplicit false
set_option maxHeartbeats 1200000
set_option maxRecDepth 30000

/-- Traverse [lo,hi) using an absolute row number. A lower cut removes the prefix. -/
def descend (lo : ℕ) (f : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | i+1 => if i < lo then 0 else descend lo f i + f i

theorem descend_eq (lo hi : ℕ) (f : ℕ → ℤ) :
    descend lo f hi = subtotal (hi-lo) (fun j ↦ f (lo+j)) := by
  induction hi with
  | zero => simp [descend, subtotal]
  | succ i ih =>
    by_cases h : i < lo
    · rw [descend, if_pos h, show i+1-lo=0 by omega, subtotal]
    · rw [descend, if_neg h, ih, show i+1-lo=i-lo+1 by omega]
      simp only [subtotal, show lo+(i-lo)=i by omega]

theorem series_eq (n : Nat) (f : Nat → Int) :
    HourMask.series n f = seriesRec n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => rw [HourMask.series,seriesRec,ih]

def budget (d f m : Nat) : Int := HourMask.fastBudget (2^224) f m (cap d)

theorem budget_eq (d f m : Nat) :
    budget d f m = seriesRec 156 (fun i => (f:Int)*allowance d m i) := by
  rw [budget,HourMask.fastBudget_eq,series_eq]
  have z : ((2^224:Nat):Int) = 2^224 := by decide
  rw [z]
  rfl

theorem single_budget (d m : Nat) : budget d 1 m = seriesRec 156 (allowance d m) := by
  simpa using budget_eq d 1 m

theorem double_budget (d m : Nat) :
    budget d 2 m = seriesRec 156 (fun i => 2 * allowance d m i) := by
  exact budget_eq d 2 m

structure Left where
  linear : Triple
  slack : Triple

def prepareLeft (N h : ℕ) (a : CellWord) (p : ℕ → Triple) : Left :=
  let m := compact N h p a true
  let radius := compact N h (fun i ↦ rowAbs (p i)) a false
  ⟨m,rowAdd (rowAbs m) radius⟩

def rightAbs (p : ℕ → Triple) (b : CellWord) (i : ℕ) : ℤ :=
  absPacket 156 (convolution (p i) (make b true))

def partialError (p : ℕ → Triple) (b a : CellWord) (h i : ℕ) : ℤ :=
  let r := leftAt a false h i
  if r == 0 then 0 else r * rightAbs p b i

theorem error_eq (N h : ℕ) (a b : CellWord) (p : ℕ → Triple) :
    descend (lower N h) (partialError p b a h) (upper N h) =
      window N h (errTerm a h p (make b true)) := by
  exact descend_eq (lower N h) (upper N h) (partialError p b a h)

def bilinear (u : Left) (b : CellWord) : ℤ :=
  convolution u.linear (make b true) + convolution u.slack (make b false)

def value (N h : ℕ) (a b : CellWord) (p : ℕ → Triple) : ℤ :=
  bilinear (prepareLeft N h a p) b +
    descend (lower N h) (partialError p b a h) (upper N h)

theorem value_eq (N h : ℕ) (a b : CellWord) (p : ℕ → Triple) :
    value N h a b p = compactValue N h a b p := by
  exact congrArg (fun u : ℤ ↦ bilinear (prepareLeft N h a p) b + u) (error_eq N h a b p)

def one (d : ℕ) (p : ℕ → Triple) (h a b mask : ℕ) : Bool :=
  FittedInt.good 156 (budget d 1 mask -
    value (3*(133+d)) h (nodeWord01 a) (nodeWord01 b) p)

def spreadOne (d : ℕ) (p z : ℕ → Triple) (h a b mask : ℕ) : Bool :=
  let n := 3*(133+d)
  let center := value n h (nodeWord01 a) (nodeWord01 b) p
  let spread := compactDelta n h z (nodeWord01 a)
  let e := convolution spread (unsignedRight (nodeWord01 b)) +
    convolution spread (make (nodeWord01 b) false)
  FittedInt.good 156 (budget d 2 mask - (center+e))

theorem one_eq (d : ℕ) (p : ℕ → Triple) (h a b mask : ℕ) :
    one d p h a b mask = quickJob d p h a b mask := by
  simp only [one, quickJob, single_budget, value_eq]

theorem spreadOne_eq (d : ℕ) (p z : ℕ → Triple) (h a b mask : ℕ) :
    spreadOne d p z h a b mask = spreadQuickOne d p z h a b mask := by
  simp only [spreadOne, spreadQuickOne, double_budget, value_eq]

end EdenPrice.Lanes.HourPrice

#print axioms EdenPrice.Lanes.HourPrice.one_eq
#print axioms EdenPrice.Lanes.HourPrice.spreadOne_eq
