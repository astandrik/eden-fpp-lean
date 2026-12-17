import FitWallInt

/-! Simultaneous integer evaluation of a rectangular grid of threshold pairs. -/
namespace FittedInt
set_option autoImplicit false
set_option maxRecDepth 8192

def radix : Nat := 256

def pw (k : Nat) (i : Int) : Int := ((1 : Nat) <<< (k*i.toNat) : Nat)

def stencil (k : Nat) : Int :=
  (law.map fun a => a.2 * pw k (a.1+9)).sum

def sel (k : Nat) (h t : Int) : Int :=
  (law.map fun a => if h ≤ t+a.1 then a.2 * pw k (a.1+9) else 0).sum

def tot (h t : Int) : Int :=
  (law.map fun a => if h ≤ t+a.1 then a.2 else 0).sum

def mark (k d : Nat) (t : Int) : Int := pw k (t+d+28)-1
def transit (k d : Nat) (t : Int) : Int := pw k (t+d+19)*stencil k - D
def tagged (k d : Nat) (h t : Int) : Int :=
  if h ≤ t then transit k d t else 0
def extra (k d : Nat) (h t : Int) : Int :=
  pw k (t+d+10)*stencil k * sel k h t - D*tot h t

def pairCost (i j : Int) (f g u v : ZF) : Int :=
  let up := ((List.range (j-i).toNat).map fun k : Nat =>
    let t := i+k
    (j-t)*u t*v t).sum
  2*D*u i*v i + 4*mixed i f g u v - transfer i u v + 4*D*up

def lane (d : Nat) : Nat := 54+d

def lump (d k w : Nat) : Int :=
  pairCost (-(d:Int)) 0 (mark k d) (tagged w d 0) (transit k d) (extra w d 0) +
  pairCost 0 (-(d:Int)) (mark w d) (tagged k d (-(d:Int))) (transit w d) (extra k d (-(d:Int)))

def ends (k : Nat) : Int :=
  pairCost 0 0 (mark k 0) (fun _ => D) (transit k 0) (fun _ => D*D)

def repeated (n : Nat) : Int := (pw radix n - 1) / (pw radix 1 - 1)
def cover (n : Nat) : Nat := (repeated n * (pw (radix-1) 1 - 1)).toNat
def good (n : Nat) (val : Int) : Bool :=
  decide (0 ≤ val) && ((val.toNat &&& cover n) == val.toNat)

def packet (d : Nat) : Int :=
  let w := radix * lane d
  bound * repeated (lane d * lane d) -
    lump d radix w / ((pw radix 1-1)*(pw w 1-1))

def endPacket : Int := bound * repeated (lane 0) - ends radix / (pw radix 1-1)
def accepts (d : Nat) : Bool := good (lane d * lane d) (packet d)
def endsOk : Bool := good (lane 0) endPacket
end FittedInt
