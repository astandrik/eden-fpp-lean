import CheckGap11At000
import CheckGap11At049
import CheckGap11At098
import CheckGap11At147
import CheckGap11At184
import CheckGap11At221
import CheckGap11At258
import CheckGap11At316
import CheckGap11At374

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows11 : ∀ i < 432, rowClaim01 11 matrixRows11 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows11_000 rows11_049) (join01_rows rows11_098 rows11_147)) (join01_rows (join01_rows rows11_184 rows11_221) (join01_rows rows11_258 (join01_rows rows11_316 rows11_374))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows11
#print axioms EdenForty.Packed.exactRows11
