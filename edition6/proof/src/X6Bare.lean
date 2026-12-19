import Std

/-! Numeric routines used by sign-check batches. The bridge verifies reduction
to the mathematical definitions. No numerical theorem is trusted by name. -/
namespace Raw1184
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3000000
set_option exponentiation.threshold 20000000

abbrev Signal := Nat → Int
def nx (d : Nat) := 3*(53+d)
def pad (d : Nat) (f : Signal) (k : Nat) : Int :=
  if k-75 < nx d then f (k-75) else 0
def pos (f : Signal) (k : Nat) := max (f k) 0
def neg (f : Signal) (k : Nat) := max (-f k) 0

def encode (bits n : Nat) (a : Signal) : Int :=
  (List.range n).foldr (fun i z ↦ a i + (z <<< bits)) 0
def line (up : Bool) (a : Nat) (d : Nat) (f : Signal) (t : Nat) : Int :=
  pad d (if up then neg f else pos f) (3*t+a)
structure Ink where
  data : Bool → Nat → Int
def read (E : Ink) (up : Bool) (c d : Nat) (f : Signal) : Int :=
  E.data up c * encode 160 123 (line up c d f)
def photo (E : Ink) (d : Nat) (f : Signal) : Int :=
  (read E false 0 d f + read E false 1 d f + read E false 2 d f) -
  (read E true 0 d f + read E true 1 d f + read E true 2 d f)

def rep (w a n : Nat) : Nat :=
  ((a <<< (w*n)) - a) / ((1 <<< w)-1)
def digit (w v i : Nat) : Nat := (v >>> (w*i)) % 2^w
def val (bits n i : Nat) : Int :=
  if n == 0 then 0 else (digit (bits+1) n i : Int) - 2^bits
def lanes : Nat := 148*828
def bias : Nat := rep 160 (1 <<< 159) lanes
def signMask (d : Nat) : Nat :=
  rep (160*148) (rep 160 (1 <<< 159) (78+d) <<< (160*25)) 828
def pass (d : Nat) (p : Int) : Bool :=
  ((p+bias).toNat &&& signMask d) == signMask d
def pay (v : Nat) : Nat := v &&& rep 160 (2^92-1) lanes

structure Input where
  cells : Nat → Nat
  count : Nat
  rays : Nat → Nat
  prices : Nat → Nat

namespace Input
def record (A : Input) (j i : Nat) : Int := val 62 (A.cells j) i
def basis (A : Input) (k : Nat) : Signal := val 53 (A.rays k)
def cost (A : Input) (j : Nat) :=
  (List.range A.count).foldl (fun a k ↦
    let v := A.basis k j
    if v == 0 then a else a + v * (pay (A.prices k) : Int)) 0
def rowOK (A : Input) (E : Ink) (k : Nat) : Bool := pass 0 (photo E 0 (A.basis k))
def empty (A : Input) (j : Nat) : Bool :=
  A.cells j == 0 && (List.range A.count).all (fun k ↦ A.basis k j == 0)
def slotOK (A : Input) (E : Ink) (d j : Nat) : Bool :=
  A.empty j || pass d (photo E d (A.record j) - A.cost j)
end Input

namespace Segment
def center (n : Nat) := rep 160 (1 <<< 159) (148*n)
def selection (d n : Nat) :=
  rep (160*148) (rep 160 (1 <<< 159) (78+d) <<< (160*25)) n
def pass (d n : Nat) (p : Int) : Bool :=
  ((p+center n).toNat &&& selection d n) == selection d n
def pay (n v : Nat) : Nat := v &&& rep 160 (2^92-1) (148*n)
def total (A : Input) (z : Nat → Nat) (n j : Nat) :=
  (List.range A.count).foldl (fun a k ↦
    let v := A.basis k j
    if v == 0 then a else a + v * (pay n (z k) : Int)) 0
def test (A : Input) (z : Nat → Nat) (E : Ink) (n d j : Nat) : Bool :=
  A.empty j || pass d n (photo E d (A.record j) - total A z n j)
end Segment

def take (n m : Nat) (p : Nat → Bool) : Bool :=
  (List.range m).all fun k ↦ p (n+k)
theorem join {a n m : Nat} {p : Nat → Bool}
    (left : take a n p = true) (right : take (a+n) m p = true) :
    take a (n+m) p = true := by
  simp only [take,List.all_eq_true,List.mem_range] at *
  intro i hi
  by_cases h : i < n
  · exact left i h
  · have e := right (i-n) (by omega)
    rwa [show a+n+(i-n)=a+i by omega] at e

def tiled : Nat → Nat → Nat
  | 0,_ => 0
  | 1,x => x
  | k+2,x => rep 23680 x (k+2)
def credit (n campaign : Nat) (f : Int) : Nat :=
  let anchor : Int := rep 160 ((1 <<< 159)+(1 <<< 30)-1) (148*n)
  (((anchor - f).toNat >>> 30) &&& campaign)

structure Leaf where
  l₀ : Int
  l₁ : Int
  l₂ : Int
  h₀ : Int
  h₁ : Int
  h₂ : Int
def Leaf.ink (x : Leaf) : Ink :=
  ⟨fun u c ↦ if u then (if c = 0 then x.h₀ else if c = 1 then x.h₁ else x.h₂)
    else (if c = 0 then x.l₀ else if c = 1 then x.l₁ else x.l₂)⟩
def append (A B : Ink) (n : Nat) : Ink :=
  ⟨fun u c ↦ A.data u c + (B.data u c <<< (23680*n))⟩

end Raw1184
#print axioms Raw1184.join
#print axioms Raw1184.Input.slotOK
#print axioms Raw1184.Segment.test
