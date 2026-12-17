import MoreMemoFactored

/-! Signed sparse rows for the second face of Memo897.fused. Computational layer only. -/
namespace Memo897.NextW
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

abbrev Form := List (Int × Int)
abbrev RightTable := Nat → Int → Form
abbrev Action := Nat → Int → Sig → Int

def applyForm (xs : Form) (f : Sig) : Int :=
  xs.foldl (fun a p => a + p.2 * f p.1) 0

def mass (xs : Form) : Nat :=
  xs.foldl (fun n p => n + p.2.natAbs) 0

def basisCode (i : Int) : Int :=
  if -33 ≤ i ∧ i < 45 then (2:Int)^(168*(i+33).toNat) else 0

def trueRight (v : Nat) (f : Sig) (i : Int) : Int :=
  linearDiff v 0 (-4) false f i

def checkRow (v : Nat) (i : Int) (row : Form) : Bool :=
  decide (mass row ≤ 10^48) &&
    (applyForm row basisCode == trueRight v basisCode i)

def checkBand (table : RightTable) (v offset width : Nat) : Bool :=
  (List.range width).all fun k =>
    let i := (offset:Int)+(k:Int)-33
    checkRow v i (table v i)

def permute (op : Action) (v u : Nat) (d : Int) (tr : Bool) (f : Sig) (i : Int) : Int :=
  if tr then linearDiff v u d tr f i else
    if v < 8 ∧ -33 ≤ i ∧ i < 45 then
      let correction := if d ≤ -4 then 0 else Lam*b*(4*evalVert v u d f i)
      op v i f + correction
    else linearDiff v u d tr f i

def runSparse (op : Action) : Run :=
  runWith (permute op) hitK hitB factored

end Memo897.NextW
