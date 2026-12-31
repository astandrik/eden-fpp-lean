import ClipBill7

namespace Port7.Boundary
open Box7
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 300000

theorem table16 :
    rowEq (primitive Port7.Boundary.price)
      (mul 783685464969600000000000000000000000000000000000000000000000000000000000000000000000000000 contact16) = true := by decide +kernel

theorem value16 (x : Change) :
    bill x 0 8 8 34598 64650 = 783685464969600000000000000000000000000000000000000000000000000000000000000000000000000000 * evaluate contact16 x := by
  rw [exact_bill, aff x, row_eq table16, distribute_mul]

#print axioms table16
#print axioms value16
end Port7.Boundary
