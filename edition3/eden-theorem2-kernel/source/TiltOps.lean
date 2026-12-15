import BatchAPI

/-! Supplemental test at η=14/1000, ρ=31441037/31250000.
The same route transports eight new prices per word. Keep advances and
non-increasing internal moves, with multiplicity. -/
namespace EdenMoment
open WideRoute EdenWorld EdenBatch

def plusPart (n x y : Nat) :=
  let z := (x ||| Wide.guard n) - WideRoute.part 80 0 n y
  let bits := (z >>> 79) &&& Wide.ones n
  z &&& ((2^79-1) * bits)

def packed (n src g dst : Nat) :=
  let w := EdenPay.selfPrice n src
  let t := EdenPay.route n dst g
  WideGeo.mux n g 83
    (w + Wide.splat (8*n) 434002860 + (2^40)*t)
    (plusPart (8*n) w t)

def term (n src g dst : Nat) :=
  EdenPay.weighted n g (packed n src g dst)

def total (n src : Nat) (groups dst : Nat → Nat) : Nat → Nat
  | 0 => 0
  | j+1 => total n src groups dst j + term n src (groups j) (dst j)

def drift (n src : Nat) (g d : Nat → Nat) : Bool :=
  let v := total n src g d 32
  let lo := Wide.splat (8*n) (2^40-1)
  let w := EdenPay.selfPrice n src
  Wide.leAll (8*n)
    (31250000000*((v >>> 40) &&& lo) + 31441037*(Wide.splat (8*n) 1000000000000 + 14*w))
    (31441037000*(v &&& lo))

def range (n src : Nat) : Bool :=
  let w := EdenPay.selfPrice n src
  Wide.leAll (8*n) (Wide.splat (8*n) 430000000) w &&
    Wide.leAll (8*n) w (Wide.splat (8*n) 1390000000)

def leaders (n orig : Nat) : Bool :=
  let mask := WideGeo.rep n (2^24)
  (orig &&& mask) == mask

def columns (z g : Nat) := part 640 (2048*g) 2048 z

def test (k x src target : Nat) :=
  range (size k) src && drift (size k) src (groups x) (columns target)

end EdenMoment
