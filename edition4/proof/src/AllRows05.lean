import CheckGap05At000
import CheckGap05At049
import CheckGap05At098
import CheckGap05At147
import CheckGap05At178
import CheckGap05At209
import CheckGap05At240
import CheckGap05At298
import CheckGap05At356

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows05 : ∀ i < 414, rowClaim01 5 matrixRows5 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows05_000 rows05_049) (join01_rows rows05_098 rows05_147)) (join01_rows (join01_rows rows05_178 rows05_209) (join01_rows rows05_240 (join01_rows rows05_298 rows05_356))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows05
#print axioms EdenForty.Packed.exactRows05
