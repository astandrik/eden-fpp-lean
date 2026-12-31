import Q7SMask
namespace EdenSeven
set_option autoImplicit false
set_option maxRecDepth 60000
set_option exponentiation.threshold 30000000

/-! The labels are expanded as a sum of short vectors with independent origins.
The selected column is read only at a leaf. -/
inductive Tree where
  | piece : Nat → Nat → Cut → Tree
  | shift : Nat → Tree → Tree
  | branch : Tree → Nat → Tree → Tree

def short (n w : Nat) := w &&& (span 256 1 n)

def emit (f : Cut → Int) : Tree → Int
  | .piece n w r => f r * short n w
  | .shift k u => emit f u <<< (256*k)
  | .branch l k u => emit f l + (emit f u <<< (256*k))

def sane (o : Nat) : Tree → Bool
  | .piece n _ _ => decide (o+n ≤ nLanes)
  | .shift k u => sane (o+k) u
  | .branch l k u => sane o l && sane (o+k) u

def count : Tree → Nat
  | .piece .. => 1
  | .shift _ u => count u
  | .branch l _ u => count l + count u

def guard (u : Tree) := sane 0 u && decide (count u ≤ 4096)

def everyCut (f : Cut → Bool) : Tree → Bool
  | .piece _ _ r => f r
  | .shift _ u => everyCut f u
  | .branch l _ u => everyCut f l && everyCut f u

def under (u : Tree) (w : Chart) (p mask : Nat) : Bool :=
  screen mask ((p:Int) - emit small u) && screen mask (w.high - emit big u)

def shade (u : Tree) (b : Chart) (d : Nat) (i : Nat) (x : Atlas) : Int :=
  unit * (100000*(ones:Int) + emit (fun r ↦ col d r i) u) -
    measure b.bank (panel 0 (2^95) x)

def sun (u : Tree) (b : Chart) (d mask : Nat) (start : Nat) (inputs : List Atlas) : Bool :=
  (inputs.zipIdx start).all fun v ↦ screen mask (shade u b d v.2 v.1)
end EdenSeven
