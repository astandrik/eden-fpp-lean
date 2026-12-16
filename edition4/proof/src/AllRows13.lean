import CheckGap13At000
import CheckGap13At049
import CheckGap13At098
import CheckGap13At147
import CheckGap13At186
import CheckGap13At225
import CheckGap13At264
import CheckGap13At322
import CheckGap13At380

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows13 : ∀ i < 438, rowClaim01 13 matrixRows13 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows13_000 rows13_049) (join01_rows rows13_098 rows13_147)) (join01_rows (join01_rows rows13_186 rows13_225) (join01_rows rows13_264 (join01_rows rows13_322 rows13_380))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows13
#print axioms EdenForty.Packed.exactRows13
