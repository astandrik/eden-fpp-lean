import Q7SBook
import Q7SSeal

/-! A second, lighter certificate on exactly the same column tree. -/
namespace EdenSeven.Reprice
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000
set_option exponentiation.threshold 40000000

abbrev Pay := Fin 6 → Int
def six (a b c d e f : Int) : Pay := fun i =>
  if i.val=0 then a else if i.val=1 then b else if i.val=2 then c
  else if i.val=3 then d else if i.val=4 then e else f

def product (a b : Pay) : Int :=
  (a 0*b 3 + a 1*b 4 + a 2*b 5) + (a 3*b 0 + a 4*b 1 + a 5*b 2)

def beam (c : Cut) : Pay := fun k => col 0 c k.val
def term (d : Nat) (r : Cut) : Int := measure book.bank (panel d (2^95) (caps d r))
def near (d mask : Nat) (v : Pay) (r c : Cut) : Bool :=
  screen mask (product v (beam c) - term d r)

def used (tr : Tree) (k : Fin 6) : Int := emit (fun r => beam r k) tr
def far (mask : Nat) (v : Pay) (tr : Tree) : Bool :=
  screen mask (v 0 - used tr 0) && screen mask (v 1 - used tr 1) &&
  screen mask (v 2 - used tr 2) && screen mask (v 3 - used tr 3) &&
  screen mask (v 4 - used tr 4) && screen mask (v 5 - used tr 5)

def four (x : Atlas) : Four := fun i => x i
def pressed (x : Atlas) : Int := price 0 book.bank (four x)

def table (base head : Nat) (p1 p2 h0 h1 : Atlas) : Pay :=
  six base (pressed p1) (pressed p2) (pressed h0) (pressed h1) head

/-- The new leaves may divide a selector but may never transfer a slot
to a different old column. -/
inductive Overlay (p : Cut → Cut → Bool) : Tree → Tree → Prop
  | leaf {n w : Nat} {r c : Cut} (h : p r c = true) : Overlay p (.piece n w r) (.piece n w c)
  | shift {k : Nat} {u v : Tree} (h : Overlay p u v) : Overlay p (.shift k u) (.shift k v)
  | branch {k : Nat} {u v s t : Tree} (h : Overlay p u v) (g : Overlay p s t) :
      Overlay p (.branch u k s) (.branch v k t)
  | divide {n w a b : Nat} {r : Cut} {l t : Tree}
      (e : short n w = short n a + short n b)
      (h : Overlay p (.piece n a r) l) (g : Overlay p (.piece n b r) t) :
      Overlay p (.piece n w r) (.branch l 0 t)

def spot (t k : Nat) := 256*(154*t+23+k)+255
def deleted (xs : List (Nat × Nat)) : Nat :=
  xs.foldr (fun a m => (1 <<< spot a.1 a.2) ||| m) 0
def reduced (mask : Nat) (xs : List (Nat × Nat)) := mask ^^^ deleted xs

structure Repriced (d ml mr : Nat) (L R : Pay) (orig replacement : Tree)
    (exceptions : List (Nat × Nat)) : Prop where
  checked : Overlay (near d ml L) orig replacement
  safe : guard replacement = true
  paid : far (reduced mr exceptions) R replacement = true

end EdenSeven.Reprice
#check EdenSeven.Reprice.Repriced
