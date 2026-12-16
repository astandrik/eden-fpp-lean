import CheckGap00At000
import CheckGap00At049
import CheckGap00At098
import CheckGap00At147
import CheckGap00At173
import CheckGap00At199
import CheckGap00At225
import CheckGap00At283
import CheckGap00At341

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows00 : ∀ i < 399, rowClaim01 0 matrixRows0 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows00_000 rows00_049) (join01_rows rows00_098 rows00_147)) (join01_rows (join01_rows rows00_173 rows00_199) (join01_rows rows00_225 (join01_rows rows00_283 rows00_341))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows00
#print axioms EdenForty.Packed.exactRows00
