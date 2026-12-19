import TriRawEvidence
import TriRawSeedWideTail
import TriRawSeedLowT1

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxHeartbeats 28000000
set_option maxRecDepth 65000
set_option exponentiation.threshold 300000

theorem evaluateLow1 : spread (highRow 1) footing = vLowT1 := by decide +kernel
theorem evaluateHigh1 : skip (high 1) = vWideTail := by decide +kernel

end EdenTri.Raw
#print axioms EdenTri.Raw.evaluateLow1
#print axioms EdenTri.Raw.evaluateHigh1
