import Q7RawEvidence
import Q7RawSeedWideTail
import Q7RawSeedLowT1

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxHeartbeats 28000000
set_option maxRecDepth 65000
set_option exponentiation.threshold 300000

theorem evaluateLow1 : spread (highRow 1) footing = vLowT1 := by decide +kernel
theorem evaluateHigh1 : skip (high 1) = vWideTail := by decide +kernel

end EdenQuad.Raw
#print axioms EdenQuad.Raw.evaluateLow1
#print axioms EdenQuad.Raw.evaluateHigh1
