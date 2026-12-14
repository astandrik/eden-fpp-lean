import ReadDigits
import BaseFast

/-! Blockwise sums of unsigned successor prices. An inactive move uses the
price at the source. Its zero difference is recovered by the common coefficient
on the other side of the final comparison. -/
namespace EdenBands
open EdenBaseFast Wide

def lim : Nat := 2^47

def trim (n x : Nat) : Nat := x % (1 <<< (80*n))
def block (n a x : Nat) : Nat := trim n (x >>> (80*a))
def low (n x : Nat) : Nat := x &&& splat n (lim-1)

/-- Select h when y ≥ x+s, l otherwise. -/
def testMask (n s x y : Nat) : Nat :=
  let v := y + splat n (2^79-s) - x
  ((v >>> 79) &&& ones n) * (2^80 - 1)

def pick (n s x y h l : Nat) : Nat :=
  ((h ^^^ l) &&& testMask n s x y) ^^^ l

def size (k : Nat) : Nat := stride k 1
def prefixes (k : Nat) : Nat := (cut k+1)*(cut k+1)
def unit (k j : Nat) : Nat := if j = 0 then cut k+1 else 1
def headDigit (k a j : Nat) := a / unit k j % (cut k+1)

def tag (k a j : Nat) : Nat :=
  if j ≤ 1 then splat (size k) (headDigit k a j)
  else EdenReads.tagsMap (cut k + 1) (4+k) (fun d v ↦ if d = 5+k-j then v else 0)

def source (k a G : Nat) : Nat := block (size k) (a * size k) G

def previous (k a G j s : Nat) : Nat :=
  if j ≤ 1 then source k (a-s*unit k j) G
  else trim (size k) (source k a G <<< (80*(s*stride k j)))

/-- The selected next price for the eastward move. -/
def east (k a G j lift : Nat) : Nat :=
  let n := size k
  let d := tag k a j
  let v := source k a G
  let p := previous k a G j 1
  let sat := pick n 0 v p p v
  let e := pick n (cut k) 0 d sat p
  pick n 1 0 d e (low n lift)

def neighbour (k a j : Nat) (right : Bool) : Nat :=
  if right then
    if j < 5+k then tag k a (j+1) else splat (size k) (cut k)
  else
    if 0 < j then tag k a (j-1) else splat (size k) (cut k)

def vertical (k a G j : Nat) (right : Bool) : Nat → Nat
  | 0 => 0
  | s+1 =>
    vertical k a G j right s +
      pick (size k) (s+1) (neighbour k a j right) (tag k a j)
        (previous k a G j (s+1)) (source k a G)

def row (k a G j lift : Nat) : Nat :=
  east k a G j lift + vertical k a G j true (cut k) + vertical k a G j false (cut k)

def total (k a G : Nat) (lift : Nat → Nat) : Nat → Nat
  | 0 => 0
  | j+1 => total k a G lift j + row k a G j (lift j)

def multiplicity (k : Nat) : Nat := (6+k)*(1+cut k+cut k)

def left (k a G F P : Nat) (lift : Nat → Nat) : Nat :=
  total k a G lift (6+k) + source k a F + source k a P

def right (k a G C U : Nat) : Nat :=
  multiplicity k * source k a G + source k a C + source k a U

def check (k a G F C P U active : Nat) (lift : Nat → Nat) : Bool :=
  let n := size k
  let l := left k a G F P lift &&& source k a active
  let r := right k a G C U
  leAll n l r

end EdenBands
