import WideOps

/-! Signed affine comparisons on packed unsigned inputs. Only the executable
operations depend on Std. The correctness proof is in WideAffineProof. -/
namespace Wide.Affine

abbrev Terms := List (Int × Nat)
def K : Int := 2^46

/-- Test the upper 33 bits of each lane. The test can be shared by all
inequalities reading this word, independently of their selectors. -/
@[inline] def bounded (n x : Nat) : Bool :=
  ((x &&& splat n (2^80 - 2^47)) == 0)

def inputs (n : Nat) (ts : Terms) : Bool := ts.all (fun t ↦ bounded n t.2)

@[inline] def weight (positive : Bool) (c : Int) : Nat :=
  if positive then c.toNat else (-c).toNat

/-- The sum of both masses is the sum of absolute coefficients. -/
def mass (positive : Bool) : Terms → Nat
  | [] => 0
  | t :: ts => weight positive t.1 + mass positive ts

def weighted (positive : Bool) : Terms → Nat
  | [] => 0
  | t :: ts => weight positive t.1 * t.2 + weighted positive ts

@[inline] def side (n : Nat) (positive : Bool) (offset : Nat) (ts : Terms) : Nat :=
  weighted positive ts + splat n offset

/-- Compare all selected lanes. Inputs must pass bounded separately.
Shifting every input by K adds K times the opposite mass to each side. -/
def check (n active : Nat) (D : Int) (ts : Terms) : Bool :=
  let p := mass true ts
  let q := mass false ts
  decide ((p+q) * 2^47 + D.natAbs < 2^79) &&
    leAll n (side n true (D.toNat + q * 2^46) ts &&& active)
      (side n false ((-D).toNat + p * 2^46) ts)

/-- Standalone version when inputs are not already checked. -/
def verify (n active : Nat) (D : Int) (ts : Terms) : Bool :=
  inputs n ts && check n active D ts

end Wide.Affine
