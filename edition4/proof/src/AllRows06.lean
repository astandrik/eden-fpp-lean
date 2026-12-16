import CheckGap06At000
import CheckGap06At049
import CheckGap06At098
import CheckGap06At147
import CheckGap06At179
import CheckGap06At211
import CheckGap06At243
import CheckGap06At301
import CheckGap06At359

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows06 : ∀ i < 417, rowClaim01 6 matrixRows6 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows06_000 rows06_049) (join01_rows rows06_098 rows06_147)) (join01_rows (join01_rows rows06_179 rows06_211) (join01_rows rows06_243 (join01_rows rows06_301 rows06_359))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows06
#print axioms EdenForty.Packed.exactRows06
