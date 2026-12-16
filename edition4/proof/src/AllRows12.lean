import CheckGap12At000
import CheckGap12At049
import CheckGap12At098
import CheckGap12At147
import CheckGap12At185
import CheckGap12At223
import CheckGap12At261
import CheckGap12At319
import CheckGap12At377

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows12 : ∀ i < 435, rowClaim01 12 matrixRows12 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows12_000 rows12_049) (join01_rows rows12_098 rows12_147)) (join01_rows (join01_rows rows12_185 rows12_223) (join01_rows rows12_261 (join01_rows rows12_319 rows12_377))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows12
#print axioms EdenForty.Packed.exactRows12
