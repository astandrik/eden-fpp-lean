import Q7TriFast

/-! Re-evaluate one right-hand profile through its 24 packed taps.
No original inflated ray is used at a removed location. -/
namespace EdenSeven.Reprice
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000
set_option exponentiation.threshold 40000000

structure Repair where
  t : Nat
  k : Nat
  ray : Cut
  bill : Cut

def removed (vs : List Repair) : List (Nat × Nat) :=
  vs.map fun v => (v.t,v.k)

def taps4 (t : Nat) : Four := fun c => field (256*154) (book.bank c).toNat t

def localBias : Nat := span 256 (1 <<< 255) 154

def localCost (t k : Nat) (x : Atlas) : Int :=
  let v := measure (taps4 t) (panel 0 (2^95) x)
  (field 256 (v+localBias).toNat (23+k) : Int) - 2^255

def checkCols (d : Nat) (v : Repair) : Nat → List Atlas → Bool
  | _,[] => true
  | i,x::xs => decide (localCost v.t v.k x ≤ unit * (feeCap + col d v.ray i)) &&
      checkCols d v (i+1) xs

def billOK (v : Repair) (R : Pay) (i : Fin 6) : Bool :=
  decide (beam v.bill i ≤ (field 256 (R i + bias).toNat (154*v.t+(23+v.k)) : Int) - 2^255)

def checkBill (v : Repair) (R : Pay) : Bool :=
  billOK v R 0 && billOK v R 1 && billOK v R 2 && billOK v R 3 &&
    billOK v R 4 && billOK v R 5

def examine (d mask : Nat) (L R : Pay) (xs : List Atlas) (v : Repair) : Bool :=
  decide (v.t < 416 ∧ v.k < 108) && near d mask L v.ray v.bill &&
    checkBill v R && checkCols d v 0 xs

def repairs (d mask : Nat) (L R : Pay) (xs : List Atlas) (vs : List Repair) :=
  vs.all (examine d mask L R xs)

structure Completed (d ml mr : Nat) (L R : Pay) (xs : List Atlas)
    (orig replacement : Tree) (vs : List Repair) : Prop where
  common : Repriced d ml mr L R orig replacement (removed vs)
  rest : repairs d ml L R xs vs = true

end EdenSeven.Reprice
#check EdenSeven.Reprice.Completed

