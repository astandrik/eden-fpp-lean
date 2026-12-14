import Recover
import Zone0000

/-! Reject zero-rate data and a stronger demand at an actual tight row. -/
namespace Tight
open WideRoute EdenWorld EdenBatch

set_option maxHeartbeats 60000000
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024

theorem reject_zero : test 0 0 = false := by decide +kernel

/-- Scalar values extracted from exactly the same packed total used by extra. -/
noncomputable def measurements (k x j : Nat) : Nat × Nat :=
  let v := EdenPay.total (size k) (block k) (groups x) (deliver x) 32
  let val := Wide.lane v j
  (Wide.lane (advances (size k) (groups x) 32) j, val % 2^40 - val / 2^40 - 1000000000)

theorem tight13 : measurements 0 Bundle0000.v0 0 = (13,14) := by decide +kernel

theorem reject_next :
    ¬ (4000000044 + (measurements 0 Bundle0000.v0 0).1 ≤
       4*(1000000000 + (measurements 0 Bundle0000.v0 0).2)) := by
  rw [tight13]
  decide

end Tight
#print axioms Tight.reject_zero
#print axioms Tight.tight13
#print axioms Tight.reject_next
