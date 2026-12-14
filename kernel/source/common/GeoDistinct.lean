import WideGeoOps

/-! Reject two overlapping targets for the same source. Zero lanes are padding. -/
namespace WideGeo

def scanTargets (n : Nat) (groups : Nat → Nat) : Nat → Nat → Bool
  | 0, _ => true
  | j+1, seen =>
    let t := fields n (groups j) 0 78
    ((seen &&& t) == 0) && scanTargets n groups j (seen ||| t)

def separate (n len : Nat) (groups : Nat → Nat) := scanTargets n groups len 0

end WideGeo
