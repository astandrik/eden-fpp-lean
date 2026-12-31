import Q7SFast
namespace EdenSeven
set_option autoImplicit false
set_option maxRecDepth 60000
set_option exponentiation.threshold 30000000

def feeCap : Int := 1024
def relief (u : Tree) (d i : Nat) : Int :=
  emit (fun r ↦ col d r i) u

def lit (w : Chart) (mask : Nat) (p : Int) (x : Atlas) : Bool :=
  screen mask (unit * (feeCap * (ones:Int) + p) - measure w.bank (panel 0 (2^95) x))

def chargePair (u : Tree) (d i : Nat) : Int :=
  let h := emit (fun r ↦ col d r i + 2^128*col d r (i+1)) u
  h + ((2^109 + 2^128 * 2^109) * (ones:Int))
def part (p : Int) (b : Nat) : Int :=
  (select 110 nLanes ((p + bias).toNat >>> b) : Int) - 2^109 * (ones:Int)

def pairPass (u : Tree) (w : Chart) (d mask i : Nat) (x y : Atlas) :=
  let r := chargePair u d i
  lit w mask (part r 0) x && lit w mask (part r 128) y

def plainPass (u : Tree) (w : Chart) (d mask i : Nat) (x : Atlas) :=
  lit w mask (relief u d i) x

def twin (u : Tree) (w : Chart) (d mask : Nat) : Nat → List Atlas → Bool
  | _, [] => true
  | _, [_] => false
  | i, x::y::xs => pairPass u w d mask i x y && twin u w d mask (i+2) xs

def single (u : Tree) (w : Chart) (d mask : Nat) (start : Nat) (xs : List Atlas) :=
  (xs.zipIdx start).all fun v ↦ plainPass u w d mask v.2 v.1

def leftPass (b : Chart) (p d mask : Nat) (r : Cut) :=
  screen mask (against b p d r)

end EdenSeven
