import WideAffineOps

/-! Compact two-term checks for all lanes, excluding no addresses. -/
namespace Wide.Affine

def allLanes (n : Nat) := splat n (2^80 - 1)

/-- Check offset + a * x + b * y ≤ 0. Both operands need one range check.
Their ranges are independent of all coefficients and offsets. -/
def pair (n : Nat) (offset a : Int) (x : Nat) (b : Int) (y : Nat) : Bool :=
  check n (allLanes n) offset [(a,x),(b,y)]

def floorLo (n g c : Nat) := pair n 0 10000000 c (-13728496) g
def floorHi (n g c : Nat) := pair n (-9999999) 13728496 g (-10000000) c
def riseLo (n g h : Nat) := pair n 0 100 g (-59) h
def riseHi (n g h : Nat) := pair n (-58) 59 h (-100) g
def halfLo (n r p : Nat) := pair n 0 1 r (-2) p
def halfHi (n r p : Nat) := pair n (-1) 2 p (-1) r

end Wide.Affine
