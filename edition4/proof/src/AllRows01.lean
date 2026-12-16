import CheckGap01At000
import CheckGap01At049
import CheckGap01At098
import CheckGap01At147
import CheckGap01At174
import CheckGap01At201
import CheckGap01At228
import CheckGap01At286
import CheckGap01At344

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem exactRows01 : ∀ i < 402, rowClaim01 1 matrixRows1 i :=
  covered01 (join01_rows (join01_rows (join01_rows rows01_000 rows01_049) (join01_rows rows01_098 rows01_147)) (join01_rows (join01_rows rows01_174 rows01_201) (join01_rows rows01_228 (join01_rows rows01_286 rows01_344))))

end EdenForty.Packed
#check EdenForty.Packed.exactRows01
#print axioms EdenForty.Packed.exactRows01
