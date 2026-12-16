import CheckGap14At000
import CheckGap14At049
import CheckGap14At098
import CheckGap14At147
import CheckGap14At187
import CheckGap14At227
import CheckGap14At267
import CheckGap14At325
import CheckGap14At383

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows14 : ∀ i < 441, rowClaim01 14 matrixRows14 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows14_000 rows14_049) (join01_rows rows14_098 rows14_147)) (join01_rows (join01_rows rows14_187 rows14_227) (join01_rows rows14_267 (join01_rows rows14_325 rows14_383))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows14
#print axioms EdenForty.Packed.exactRows14
