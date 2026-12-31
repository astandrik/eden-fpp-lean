import Q7RawEval
import Q7RawCheckedLowPhi

namespace EdenQuad.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem tableA3_0 : gridCheck (-20) cacheA3 (stepFact 3 vLowPhi) 0 16 = true := by decide +kernel
theorem tableA3_16 : gridCheck (-20) cacheA3 (stepFact 3 vLowPhi) 16 16 = true := by decide +kernel
theorem tableA3_32 : gridCheck (-20) cacheA3 (stepFact 3 vLowPhi) 32 16 = true := by decide +kernel
theorem tableA3_48 : gridCheck (-20) cacheA3 (stepFact 3 vLowPhi) 48 16 = true := by decide +kernel
theorem tableA3_64 : gridCheck (-20) cacheA3 (stepFact 3 vLowPhi) 64 16 = true := by decide +kernel
theorem tableA3_80 : gridCheck (-20) cacheA3 (stepFact 3 vLowPhi) 80 16 = true := by decide +kernel
theorem tableA3_96 : gridCheck (-20) cacheA3 (stepFact 3 vLowPhi) 96 16 = true := by decide +kernel
theorem tableA3_112 : gridCheck (-20) cacheA3 (stepFact 3 vLowPhi) 112 16 = true := by decide +kernel
theorem tableA3_128 : gridCheck (-20) cacheA3 (stepFact 3 vLowPhi) 128 4 = true := by decide +kernel

theorem tableA3 : Boxed (-20) 12 cacheA3 (stepFact 3 vLowPhi) :=
  box_done (n:=132) (grid_append (x:=64) (y:=68) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) tableA3_0 tableA3_16) (grid_append (x:=16) (y:=16) tableA3_32 tableA3_48)) (grid_append (x:=32) (y:=36) (grid_append (x:=16) (y:=16) tableA3_64 tableA3_80) (grid_append (x:=16) (y:=20) tableA3_96 (grid_append (x:=16) (y:=4) tableA3_112 tableA3_128)))) rfl

theorem boundA3 : StepTable 3 cacheA3 :=
  step_check 3 vLowPhi cacheA3 seedLowPhi tableA3

end EdenQuad.Raw
#print axioms EdenQuad.Raw.tableA3
#print axioms EdenQuad.Raw.boundA3
