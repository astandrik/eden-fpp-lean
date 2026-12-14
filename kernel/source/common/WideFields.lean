import Std

/-! Literal 640-bit row fields. No IDs, prices or selectors outside these
fields are inspected by the geometric routines. -/
namespace WideGeo

def extract (x off width : Nat) := (x >>> off) % (2^width)
def base (x : Nat) := extract x 24 65
def tag (x j : Nat) := extract x (89+65*j) 65
def target (g : Nat) := extract g 0 78
def rotation (g : Nat) := extract g 78 4
def flip (g : Nat) : Bool := ((g >>> 82) % 2 == 1)
def adv (g : Nat) : Bool := ((g >>> 83) % 2 == 1)
def origin (g j : Nat) := extract g (84+3*j) 3
def fill (g : Nat) := extract g 93 2
def ordinary (g : Nat) := extract g 95 3
def extra (g : Nat) := extract g 98 3

def mask (s m : Nat) : Nat :=
  base s ||| (if m.testBit 0 then tag s 0 else 0) |||
    (if m.testBit 1 then tag s 1 else 0) ||| (if m.testBit 2 then tag s 2 else 0)

def copy (c m : Nat) : Bool :=
  if c = 1 then true else if 2 ≤ c ∧ c ≤ 4 then m.testBit (c-2) else false

def move (g m : Nat) : Nat :=
  (if copy (origin g 0) m then 1 else 0) +
  (if copy (origin g 1) m then 2 else 0) +
  (if copy (origin g 2) m then 4 else 0)

def additional (g m j : Nat) : Nat :=
  if (extra g).testBit j && m.testBit j then 1 else 0

def rate (g m : Nat) : Nat :=
  if fill g != 0 && m.testBit (fill g - 1) then 0
  else ordinary g + additional g m 0 + additional g m 1 + additional g m 2

end WideGeo
