import CheckGap16At000
import CheckGap16At049
import CheckGap16At098
import CheckGap16At147
import CheckGap16At189
import CheckGap16At231
import CheckGap16At273
import CheckGap16At331
import CheckGap16At389

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows16 : ∀ i < 447, rowClaim01 16 matrixRows16 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows16_000 rows16_049) (join01_rows rows16_098 rows16_147)) (join01_rows (join01_rows rows16_189 rows16_231) (join01_rows rows16_273 (join01_rows rows16_331 rows16_389))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows16
#print axioms EdenForty.Packed.exactRows16
