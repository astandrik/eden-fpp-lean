import CheckGap07At000
import CheckGap07At049
import CheckGap07At098
import CheckGap07At147
import CheckGap07At180
import CheckGap07At213
import CheckGap07At246
import CheckGap07At304
import CheckGap07At362

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows07 : ∀ i < 420, rowClaim01 7 matrixRows7 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows07_000 rows07_049) (join01_rows rows07_098 rows07_147)) (join01_rows (join01_rows rows07_180 rows07_213) (join01_rows rows07_246 (join01_rows rows07_304 rows07_362))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows07
#print axioms EdenForty.Packed.exactRows07
