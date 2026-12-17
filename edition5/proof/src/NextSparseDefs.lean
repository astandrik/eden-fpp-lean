import NextMixed
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000
namespace EdenPrice.Lanes.NextSparse
/-- Half-open bounds and strict growth. This checker never inspects unselected rows. -/
def sortedRange (lo hi : Nat) : List Nat → Bool
  | [] => true
  | i :: rest => decide (lo ≤ i) && decide (i < hi) && sortedRange (i+1) hi rest

def legal (N h : Nat) (xs : List Nat) : Bool :=
  sortedRange (lower N h) (upper N h) xs

def gather (f : Nat → Int) : List Nat → Int
  | [] => 0
  | i :: rest => f i + gather f rest

def chosen (xs : List Nat) (h : Nat) (a : CellWord) (p : Nat → Triple) : Triple :=
  let f (k : Nat) := gather (fun i => leftAt a false h i * (p i).atC k) xs
  ⟨f 0,f 1,f 2⟩

def rowSub (p q : Triple) : Triple := ⟨p.x-q.x,p.y-q.y,p.z-q.z⟩

def tight (xs : List Nat) (h : Nat) (a b : CellWord) (p : Nat → Triple) : Int :=
  gather (errTerm a h p (make b true)) xs

def plusCost (xs : List Nat) (N h : Nat) (a b : CellWord) (p : Nat → Triple) : Int :=
  let x := compact N h p a true
  let e := compact N h (fun i => rowAbs (p i)) a false
  let residual := rowSub e (chosen xs h a (fun i => rowAbs (p i)))
  convolution x (make b true) + convolution (rowAdd (rowAbs x) e) (make b false) +
    (tight xs h a b p + convolution residual (unsignedRight b))

def one (xs : List Nat) (d : Nat) (p : Nat → Triple) (h a b mask : Nat) : Bool :=
  legal (3*(133+d)) h xs &&
    FittedInt.good 156 (HourPrice.budget d 1 mask -
      plusCost xs (3*(133+d)) h (nodeWord01 a) (nodeWord01 b) p)

def spreadOne (xs : List Nat) (d : Nat) (p z : Nat → Triple) (h a b mask : Nat) : Bool :=
  let n := 3*(133+d)
  let center := plusCost xs n h (nodeWord01 a) (nodeWord01 b) p
  let spread := compactDelta n h z (nodeWord01 a)
  let e := convolution spread (unsignedRight (nodeWord01 b)) +
    convolution spread (make (nodeWord01 b) false)
  legal n h xs && FittedInt.good 156 (HourPrice.budget d 2 mask - (center+e))
end EdenPrice.Lanes.NextSparse
