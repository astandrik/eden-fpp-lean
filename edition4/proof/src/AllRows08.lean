import CheckGap08At000
import CheckGap08At049
import CheckGap08At098
import CheckGap08At147
import CheckGap08At181
import CheckGap08At215
import CheckGap08At249
import CheckGap08At307
import CheckGap08At365

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows08 : ∀ i < 423, rowClaim01 8 matrixRows8 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows08_000 rows08_049) (join01_rows rows08_098 rows08_147)) (join01_rows (join01_rows rows08_181 rows08_215) (join01_rows rows08_249 (join01_rows rows08_307 rows08_365))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows08
#print axioms EdenForty.Packed.exactRows08
