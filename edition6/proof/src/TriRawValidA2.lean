import TriRawEval
import TriRawCheckedLowPhi

namespace EdenTri.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem tableA2_0 : gridCheck (-20) cacheA2 (stepFact 2 vLowPhi) 0 16 = true := by decide +kernel

theorem tableA2_16 : gridCheck (-20) cacheA2 (stepFact 2 vLowPhi) 16 16 = true := by decide +kernel

theorem tableA2_32 : gridCheck (-20) cacheA2 (stepFact 2 vLowPhi) 32 16 = true := by decide +kernel

theorem tableA2_48 : gridCheck (-20) cacheA2 (stepFact 2 vLowPhi) 48 16 = true := by decide +kernel

theorem tableA2_64 : gridCheck (-20) cacheA2 (stepFact 2 vLowPhi) 64 16 = true := by decide +kernel

theorem tableA2_80 : gridCheck (-20) cacheA2 (stepFact 2 vLowPhi) 80 16 = true := by decide +kernel

theorem tableA2_96 : gridCheck (-20) cacheA2 (stepFact 2 vLowPhi) 96 16 = true := by decide +kernel

theorem tableA2_112 : gridCheck (-20) cacheA2 (stepFact 2 vLowPhi) 112 16 = true := by decide +kernel

theorem tableA2_128 : gridCheck (-20) cacheA2 (stepFact 2 vLowPhi) 128 4 = true := by decide +kernel

theorem tableA2 : Boxed (-20) 12 cacheA2 (stepFact 2 vLowPhi) :=
  box_done (n:=132) (grid_append (x:=64) (y:=68) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) tableA2_0 tableA2_16) (grid_append (x:=16) (y:=16) tableA2_32 tableA2_48)) (grid_append (x:=32) (y:=36) (grid_append (x:=16) (y:=16) tableA2_64 tableA2_80) (grid_append (x:=16) (y:=20) tableA2_96 (grid_append (x:=16) (y:=4) tableA2_112 tableA2_128)))) rfl


theorem boundA2 : StepTable 2 cacheA2 :=
  step_check 2 vLowPhi cacheA2 seedLowPhi tableA2

end EdenTri.Raw
#print axioms EdenTri.Raw.tableA2
#print axioms EdenTri.Raw.boundA2
