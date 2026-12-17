import BothCore
import NextWDirectProof
import MoreZBridge

namespace Both897
open Arithmetic897 Memo897 Tail897
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 60000

theorem slabFull_eq : slabFull = slab := by
  rw [slabFull, Faces897.balanced_eq, tryZ_eq, recover]
  exact Memo897.NextW.slabDirect_eq

theorem batchFull_eq : batchFull = batch := congrArg gather slabFull_eq

#print axioms slabFull_eq
#print axioms batchFull_eq
end Both897
