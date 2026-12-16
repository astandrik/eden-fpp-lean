import CheckGap10At000
import CheckGap10At049
import CheckGap10At098
import CheckGap10At147
import CheckGap10At183
import CheckGap10At219
import CheckGap10At255
import CheckGap10At313
import CheckGap10At371

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows10 : ∀ i < 429, rowClaim01 10 matrixRows10 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows10_000 rows10_049) (join01_rows rows10_098 rows10_147)) (join01_rows (join01_rows rows10_183 rows10_219) (join01_rows rows10_255 (join01_rows rows10_313 rows10_371))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows10
#print axioms EdenForty.Packed.exactRows10
