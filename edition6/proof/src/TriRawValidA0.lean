import TriRawEval
import TriRawCheckedLowPhi

namespace EdenTri.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem tableA0_0 : gridCheck (-20) cacheA0 (stepFact 0 vLowPhi) 0 16 = true := by decide +kernel

theorem tableA0_16 : gridCheck (-20) cacheA0 (stepFact 0 vLowPhi) 16 16 = true := by decide +kernel

theorem tableA0_32 : gridCheck (-20) cacheA0 (stepFact 0 vLowPhi) 32 16 = true := by decide +kernel

theorem tableA0_48 : gridCheck (-20) cacheA0 (stepFact 0 vLowPhi) 48 16 = true := by decide +kernel

theorem tableA0_64 : gridCheck (-20) cacheA0 (stepFact 0 vLowPhi) 64 16 = true := by decide +kernel

theorem tableA0_80 : gridCheck (-20) cacheA0 (stepFact 0 vLowPhi) 80 16 = true := by decide +kernel

theorem tableA0_96 : gridCheck (-20) cacheA0 (stepFact 0 vLowPhi) 96 16 = true := by decide +kernel

theorem tableA0_112 : gridCheck (-20) cacheA0 (stepFact 0 vLowPhi) 112 16 = true := by decide +kernel

theorem tableA0_128 : gridCheck (-20) cacheA0 (stepFact 0 vLowPhi) 128 4 = true := by decide +kernel

theorem tableA0 : Boxed (-20) 12 cacheA0 (stepFact 0 vLowPhi) :=
  box_done (n:=132) (grid_append (x:=64) (y:=68) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) tableA0_0 tableA0_16) (grid_append (x:=16) (y:=16) tableA0_32 tableA0_48)) (grid_append (x:=32) (y:=36) (grid_append (x:=16) (y:=16) tableA0_64 tableA0_80) (grid_append (x:=16) (y:=20) tableA0_96 (grid_append (x:=16) (y:=4) tableA0_112 tableA0_128)))) rfl


theorem boundA0 : StepTable 0 cacheA0 :=
  step_check 0 vLowPhi cacheA0 seedLowPhi tableA0

end EdenTri.Raw
#print axioms EdenTri.Raw.tableA0
#print axioms EdenTri.Raw.boundA0
