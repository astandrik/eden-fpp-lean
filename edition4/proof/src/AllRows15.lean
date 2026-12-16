import CheckGap15At000
import CheckGap15At049
import CheckGap15At098
import CheckGap15At147
import CheckGap15At188
import CheckGap15At229
import CheckGap15At270
import CheckGap15At328
import CheckGap15At386

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows15 : ∀ i < 444, rowClaim01 15 matrixRows15 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows15_000 rows15_049) (join01_rows rows15_098 rows15_147)) (join01_rows (join01_rows rows15_188 rows15_229) (join01_rows rows15_270 (join01_rows rows15_328 rows15_386))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows15
#print axioms EdenForty.Packed.exactRows15
