import WideScaleOps

/-! A trace of exact discounted steps and masked price comparisons. The
arithmetic operands are checked on all lanes, including inactive ones. -/
namespace Wide.Trace
open Scale Affine

structure Band where
  size : Nat
  initial : Nat
  first : Nat
  active : Nat
  raised : Nat → Nat
  other : Nat → Nat
  cap : Nat → Nat
  reserve : Nat → Int

structure State where
  discount : Nat
  charge : Nat
  ok : Bool

def start (t : Band) : State :=
  ⟨clip t.size t.initial, clip t.size t.first, bounded t.size t.initial && bounded t.size t.first⟩

def next (t : Band) (m : Nat) (s : State) : State :=
  let n := t.size
  let d := scale n s.discount 0
  let y := scale n s.charge 99 + 2 * clip n (t.raised m)
  let z := 2 * d
  let u := y - z
  let ok := s.ok && bounded n (t.raised m) && leAll n z y && bounded n u &&
    bounded n (t.other m) && bounded n (t.cap m) &&
    check n t.active (t.reserve m) [(1,u),(1,t.other m),(-1,t.cap m)]
  ⟨d,u,ok⟩

def run (t : Band) : Nat → State
  | 0 => start t
  | m+1 => next t (m+1) (run t m)

def signedValue (x i : Nat) : Int := (lane x i : Int) - 2^46

/-- Independent signed interpretation at one address. -/
def scalar (t : Band) (i : Nat) : Nat → Int × Int
  | 0 => (signedValue t.initial i, signedValue t.first i)
  | m+1 =>
    let p := scalar t i m
    let d := 59 * p.1 / 100
    (d, (59 * p.2 + 99) / 100 + 2 * (signedValue (t.raised (m+1)) i - d))

end Wide.Trace
