import Std

/-! Address-based base costs. The first digit is most significant.
The caller supplies total tables and iterates exactly over [0,count k).
All arithmetic on values is signed and uses Euclidean division. -/
namespace EdenBaseFast

abbrev Data := Nat → Nat → Int

def cut : Nat → Nat
  | 0 => 13
  | 1 => 8
  | 2 => 5
  | 3 => 4
  | _ => 3

def count (k : Nat) : Nat := (cut k + 1)^(6+k)

@[inline] def stride (k j : Nat) : Nat := (cut k + 1)^(5+k-j)
@[inline] def digit (k n j : Nat) : Nat := n / stride k j % (cut k + 1)

def hasZero (b n : Nat) : Nat → Bool
  | 0 => false
  | len+1 => n % b == 0 || hasZero b (n / b) len

def valid (k n : Nat) : Bool := hasZero (cut k + 1) n (6+k)

def packDigits (b : Nat) (x : Nat → Nat) : Nat → Nat
  | 0 => 0
  | len+1 => packDigits b x len * b + x len

def encode (k : Nat) (x : Nat → Nat) : Nat := packDigits (cut k + 1) x (6+k)

/-- Compute this address once per word. A rise at a zero then clears just that digit. -/
def lifted (k n : Nat) : Nat := encode k (fun j => min (cut k) (digit k n j + 1))

/-- Each lookup edits one digit of n by subtracting an exact stride multiple. -/
def descent (g : Data) (k n step d : Nat) (v : Int) (t : Nat) : Nat → Int
  | 0 => 0
  | h+1 =>
    if t ≤ h then
      descent g k n step d v t h + (g k (n - (d-h) * step) - v)
    else 0

def row (g : Data) (k n up : Nat) (v : Int) (j : Nat) : Int :=
  let step := stride k j
  let d := digit k n j
  let east := if d = 0 then (100 * g k (up - step) + 58) / 59 - v
    else
      let delta := g k (n - step) - v
      if d = cut k then max 0 delta else delta
  east +
    (if j < 5+k then descent g k n step d v (digit k n (j+1)) d else 0) +
    (if 0 < j then descent g k n step d v (digit k n (j-1)) d else 0)

def sumRows (g : Data) (k n up : Nat) (v : Int) : Nat → Int
  | 0 => 0
  | len+1 => sumRows g k n up v len + row g k n up v len

/-- The denominator of rate is fixed at ten million. -/
def base (rate : Int) (g f R : Data) (k n : Nat) : Int :=
  let v := g k n
  let up := lifted k n
  sumRows g k n up v (6+k) + f k n - rate * v / 10000000 +
    (if 0 < k ∧ k < 6 then (R k n + 1) / 2 else 0)

def baseWord (rate : Int) (g f R u : Data) (k n : Nat) : Bool :=
  if valid k n then u k n == base rate g f R k n else true

def first (k : Nat) : Nat := encode k (fun j => if j = 0 then 0 else cut k)
def last (k : Nat) : Nat := encode k (fun j => if j = 5+k then 0 else cut k)

def tip (rate : Int) (g f R : Data) (k : Nat) : Int :=
  41 * base rate g f R k (first k) + 200 * g k (last k)

end EdenBaseFast

namespace EdenBaseFast
/-- Width 10 needs one extra explicit gap before the uniform reserve applies. -/
def stop (k : Nat) := if k = 4 then 4 else cut k
theorem stop_ge (k : Nat) : cut k ≤ stop k := by
  by_cases h : k = 4
  · subst k
    decide
  · simp [stop,h]
end EdenBaseFast
