import MoreMemoInputs
import MoreDirectDefs

/- One physical projection per row of the unchanged upper witness. -/
namespace Tail897
open Arithmetic897 Accelerate897 Memo897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

structure Item where
  gate : Nat
  anchor : Int
  mass : Int

abbrev Bank := Nat → Item

def asInt (k : Nat) : Int := (k : Int) - 21

def projection (j : Int) : Int :=
  if j % 3 = 0 then b * cacheP j else 0

def physical (j : Int) : Int :=
  if j % 3 = 0 then 1 else 0

def tick (d : Nat) : Nat := 1344*d

/-- The intercept is sampled from a physical input. Its value is tied to
    every permitted column by the finite test below. -/
def offsetZ (d : Nat) : Int :=
  projection (21+3*(d:Int)) - (projection 21 <<< tick d)

def goodShift (d : Nat) : Bool :=
  (List.range 54).all fun k =>
    let j := asInt k
    projection (j + 3*(d:Int)) == (projection j <<< tick d) + physical j * offsetZ d

def colsZ (v : Nat) (i : Int) : List (Int × Int) :=
  raw.zip ((Z v).getD (raw.idxOf i) [])

def safeZ (g : Nat) (p : Int × Int) : Bool :=
  p.2 == 0 || decide (-21 ≤ p.1 ∧ p.1 ≤ 32 ∧ 21 ≤ p.1 + 3*(g:Int))

def goodLine (v : Nat) (i : Int) (a : Item) : Bool :=
  ((a.anchor == directZ v projection i) && (a.mass == directZ v physical i)) &&
    (colsZ v i).all (safeZ a.gate)

def goodBank (v : Nat) (w : Bank) : Bool :=
  (List.range 54).all fun k => goodLine v (asInt k) (w k)

def emit (d : Nat) (z : Item) : Int :=
  let firstValue := z.anchor <<< tick d
  if z.mass = 0 then firstValue else firstValue + z.mass*offsetZ d

end Tail897
