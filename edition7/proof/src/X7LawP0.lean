import X7Archive
namespace Raw1329.Stone
open Signed1329.Poly
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 48000
set_option exponentiation.threshold 22000000
theorem valid0_13 : Valid 0 13 (interpreted (piece 0 13)) :=
  row_valid (by decide +kernel)
end Raw1329.Stone
#print axioms Raw1329.Stone.valid0_13
