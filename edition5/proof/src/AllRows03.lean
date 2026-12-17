import CheckGap03At000
import CheckGap03At049
import CheckGap03At098
import CheckGap03At147
import CheckGap03At176
import CheckGap03At205
import CheckGap03At234
import CheckGap03At292
import CheckGap03At350

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows03 : ∀ i < 408, rowClaim01 3 matrixRows3 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows03_000 rows03_049) (join01_rows rows03_098 rows03_147)) (join01_rows (join01_rows rows03_176 rows03_205) (join01_rows rows03_234 (join01_rows rows03_292 rows03_350))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows03
#print axioms EdenForty.Packed.exactRows03
