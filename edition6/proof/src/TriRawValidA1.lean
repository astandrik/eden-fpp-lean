import TriRawEval
import TriRawCheckedLowPhi

namespace EdenTri.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem tableA1_0 : gridCheck (-20) cacheA1 (stepFact 1 vLowPhi) 0 16 = true := by decide +kernel

theorem tableA1_16 : gridCheck (-20) cacheA1 (stepFact 1 vLowPhi) 16 16 = true := by decide +kernel

theorem tableA1_32 : gridCheck (-20) cacheA1 (stepFact 1 vLowPhi) 32 16 = true := by decide +kernel

theorem tableA1_48 : gridCheck (-20) cacheA1 (stepFact 1 vLowPhi) 48 16 = true := by decide +kernel

theorem tableA1_64 : gridCheck (-20) cacheA1 (stepFact 1 vLowPhi) 64 16 = true := by decide +kernel

theorem tableA1_80 : gridCheck (-20) cacheA1 (stepFact 1 vLowPhi) 80 16 = true := by decide +kernel

theorem tableA1_96 : gridCheck (-20) cacheA1 (stepFact 1 vLowPhi) 96 16 = true := by decide +kernel

theorem tableA1_112 : gridCheck (-20) cacheA1 (stepFact 1 vLowPhi) 112 16 = true := by decide +kernel

theorem tableA1_128 : gridCheck (-20) cacheA1 (stepFact 1 vLowPhi) 128 4 = true := by decide +kernel

theorem tableA1 : Boxed (-20) 12 cacheA1 (stepFact 1 vLowPhi) :=
  box_done (n:=132) (grid_append (x:=64) (y:=68) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) tableA1_0 tableA1_16) (grid_append (x:=16) (y:=16) tableA1_32 tableA1_48)) (grid_append (x:=32) (y:=36) (grid_append (x:=16) (y:=16) tableA1_64 tableA1_80) (grid_append (x:=16) (y:=20) tableA1_96 (grid_append (x:=16) (y:=4) tableA1_112 tableA1_128)))) rfl


theorem boundA1 : StepTable 1 cacheA1 :=
  step_check 1 vLowPhi cacheA1 seedLowPhi tableA1

end EdenTri.Raw
#print axioms EdenTri.Raw.tableA1
#print axioms EdenTri.Raw.boundA1
