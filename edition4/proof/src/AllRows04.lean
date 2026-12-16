import CheckGap04At000
import CheckGap04At049
import CheckGap04At098
import CheckGap04At147
import CheckGap04At177
import CheckGap04At207
import CheckGap04At237
import CheckGap04At295
import CheckGap04At353

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows04 : ∀ i < 411, rowClaim01 4 matrixRows4 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows04_000 rows04_049) (join01_rows rows04_098 rows04_147)) (join01_rows (join01_rows rows04_177 rows04_207) (join01_rows rows04_237 (join01_rows rows04_295 rows04_353))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows04
#print axioms EdenForty.Packed.exactRows04
