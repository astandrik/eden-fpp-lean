import Q7RawEvidence
import Q7RawSeedWideTail
import Q7RawSeedLowT3

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxHeartbeats 28000000
set_option maxRecDepth 65000
set_option exponentiation.threshold 300000

theorem evaluateLow3 : spread (highRow 3) footing = vLowT3 := by decide +kernel
theorem evaluateHigh3 : skip (high 3) = vWideTail := by decide +kernel

end EdenQuad.Raw
#print axioms EdenQuad.Raw.evaluateLow3
#print axioms EdenQuad.Raw.evaluateHigh3
