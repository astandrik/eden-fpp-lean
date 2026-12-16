import CheckGap09At000
import CheckGap09At049
import CheckGap09At098
import CheckGap09At147
import CheckGap09At182
import CheckGap09At217
import CheckGap09At252
import CheckGap09At310
import CheckGap09At368

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows09 : ∀ i < 426, rowClaim01 9 matrixRows9 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows09_000 rows09_049) (join01_rows rows09_098 rows09_147)) (join01_rows (join01_rows rows09_182 rows09_217) (join01_rows rows09_252 (join01_rows rows09_310 rows09_368))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows09
#print axioms EdenForty.Packed.exactRows09
