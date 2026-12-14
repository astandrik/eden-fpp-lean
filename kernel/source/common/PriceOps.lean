import WideGeoOps

/-! A lane of 640 bits carries eight 80-bit signed-comparison channels.
Each channel accumulates the two nonnegative sides in separate 40-bit fields. -/
namespace EdenPay
open WideGeo

def repeat8 (z : Nat) := Wide.splat 8 z
def stripe (j : Nat) :=
  ((List.range 8).map (fun m ↦ if m.testBit j then (2^80-1) <<< (80*m) else 0)).sum

def signal (n g j : Nat) :=
  let p := 84+3*j
  let a := rep n (stripe 0)
  let b := rep n (stripe 1)
  let c := rep n (stripe 2)
  mux n g (p+2) (mux n g (p+1) 0 (mux n g p 0 c))
    (mux n g (p+1) (mux n g p b a) (mux n g p (rep n m640) 0))

def pick (f x y : Nat) := y ^^^ ((x ^^^ y) &&& f)
def spread (n w m : Nat) :=
  Wide.ones 8 * fields n w (320+40*m) 31

def route (n w g : Nat) :=
  let f0 := signal n g 0
  let f1 := signal n g 1
  let f2 := signal n g 2
  let p := fun k ↦ pick f0 (spread n w (k+1)) (spread n w k)
  pick f2 (pick f1 (p 6) (p 4)) (pick f1 (p 2) (p 0))

def identityCode : Nat := (2+8*3+64*4) <<< 84
def selfPrice (n w : Nat) := route n w (rep n identityCode)

def fillBits (n g : Nat) :=
  mux n g 94 (mux n g 93 (rep n (stripe 2)) (rep n (stripe 1)))
    (mux n g 93 (rep n (stripe 0)) 0)

def chargeBit (n g j x : Nat) :=
  mux n g (98+j) (x &&& rep n (stripe j)) 0

def weighted (n g v : Nat) :=
  let x := v ^^^ (v &&& fillBits n g)
  let b0 := mux n g 95 x 0
  let b1 := mux n g 96 x 0
  let b2 := mux n g 97 x 0
  b0+2*b1+4*b2+chargeBit n g 0 x+chargeBit n g 1 x+chargeBit n g 2 x

def packed (n src g dst : Nat) :=
  let z := mux n g 83 (Wide.splat (8*n) 434953314) 0
  selfPrice n src + z + (2^40) * route n dst g

def term (n src g dst : Nat) := weighted n g (packed n src g dst)

def total (n src : Nat) (groups dst : Nat → Nat) : Nat → Nat
  | 0 => 0
  | j+1 => total n src groups dst j + term n src (groups j) (dst j)

def paid (n src : Nat) (groups dst : Nat → Nat) (len : Nat) : Bool :=
  let v := total n src groups dst len
  let lo := Wide.splat (8*n) (2^40-1)
  decide (len ≤ 32) &&
    Wide.leAll (8*n) (((v >>> 40) &&& lo) + Wide.splat (8*n) 1000000000) (v &&& lo)

end EdenPay
