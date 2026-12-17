import HourMask

set_option autoImplicit false
set_option maxHeartbeats 1200000
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

namespace HourMask
def series : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => f 0 + (2:Int)^256 * series n (fun i => f (i+1))

theorem linear (n : Nat) (x y : Int) (f : Nat → Nat) :
    series n (fun j => x - y * (f j : Int)) =
     x * (pack 256 n (fun _ => 1) : Int) - y * (pack 256 n f : Int) := by
  induction n generalizing f with
  | zero => simp [pack, series]
  | succ n ih =>
    rw [series, ih (fun i => f (i+1))]
    simp only [pack, Int.natCast_add, Int.natCast_mul, Int.natCast_pow, Int.natCast_one]
    have two : ((2 : Nat) : Int) = (2:Int) := rfl
    rw [two]
    generalize (2:Int)^256 = k
    grind

def fastBudget (z q m : Nat) (cap : Int) : Int :=
  (q:Int) * ((z:Int)*(lanes:Int) - ((z:Int)-cap) * (combined m : Int))

theorem fastBudget_eq (z q m : Nat) (cap : Int) :
    fastBudget z q m cap =
    series 156 (fun j => (q:Int) * (if m.testBit j then cap else (z:Int))) := by
  rw [fastBudget,combined_eq,← lanes_value]
  have identity :
      (fun j => (q:Int) * (if m.testBit j then cap else (z:Int))) =
      (fun j => (q:Int)*z - ((q:Int)*(z-cap)) * (unitBit m j : Int)) := by
    funext j
    unfold unitBit
    cases u : m.testBit j <;> simp <;> grind
  rw [identity,linear]
  grind

#print axioms fastBudget_eq
end HourMask
