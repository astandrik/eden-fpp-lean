import CheckGap02At000
import CheckGap02At049
import CheckGap02At098
import CheckGap02At147
import CheckGap02At175
import CheckGap02At203
import CheckGap02At231
import CheckGap02At289
import CheckGap02At347

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows02 : ∀ i < 405, rowClaim01 2 matrixRows2 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows02_000 rows02_049) (join01_rows rows02_098 rows02_147)) (join01_rows (join01_rows rows02_175 rows02_203) (join01_rows rows02_231 (join01_rows rows02_289 rows02_347))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows02
#print axioms EdenForty.Packed.exactRows02
