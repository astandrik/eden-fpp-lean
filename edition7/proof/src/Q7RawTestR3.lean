import Q7RawRproof

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 55000
set_option maxHeartbeats 26000000
set_option exponentiation.threshold 300000

theorem proj3 : stream (high 3) = cacheR3 := by decide +kernel
theorem coverage3 : ∀ i : Fin 17, enough cacheR3 i.val = true := by decide +kernel

end EdenQuad.Raw
#print axioms EdenQuad.Raw.proj3
#print axioms EdenQuad.Raw.coverage3
