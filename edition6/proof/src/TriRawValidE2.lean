import TriRawEval
import TriRawCheckedLowPhi
import TriRawCheckedLowPsi
import TriRawPreT2

namespace EdenTri.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem tableE2_0 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 0 8 = true := by decide +kernel

theorem tableE2_8 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 8 8 = true := by decide +kernel

theorem tableE2_16 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 16 8 = true := by decide +kernel

theorem tableE2_24 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 24 8 = true := by decide +kernel

theorem tableE2_32 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 32 8 = true := by decide +kernel

theorem tableE2_40 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 40 8 = true := by decide +kernel

theorem tableE2_48 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 48 8 = true := by decide +kernel

theorem tableE2_56 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 56 8 = true := by decide +kernel

theorem tableE2_64 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 64 8 = true := by decide +kernel

theorem tableE2_72 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 72 8 = true := by decide +kernel

theorem tableE2_80 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 80 8 = true := by decide +kernel

theorem tableE2_88 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 88 8 = true := by decide +kernel

theorem tableE2_96 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 96 8 = true := by decide +kernel

theorem tableE2_104 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 104 8 = true := by decide +kernel

theorem tableE2_112 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 112 8 = true := by decide +kernel

theorem tableE2_120 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 120 8 = true := by decide +kernel

theorem tableE2_128 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 128 8 = true := by decide +kernel

theorem tableE2_136 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 136 8 = true := by decide +kernel

theorem tableE2_144 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 144 8 = true := by decide +kernel

theorem tableE2_152 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 152 8 = true := by decide +kernel

theorem tableE2_160 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 160 8 = true := by decide +kernel

theorem tableE2_168 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 168 8 = true := by decide +kernel

theorem tableE2_176 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 176 8 = true := by decide +kernel

theorem tableE2_184 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 184 8 = true := by decide +kernel

theorem tableE2_192 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 192 8 = true := by decide +kernel

theorem tableE2_200 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 200 8 = true := by decide +kernel

theorem tableE2_208 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 208 8 = true := by decide +kernel

theorem tableE2_216 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 216 8 = true := by decide +kernel

theorem tableE2_224 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 224 8 = true := by decide +kernel

theorem tableE2_232 : gridCheck (-29) cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) 232 8 = true := by decide +kernel

theorem tableE2 : Boxed (-29) 30 cacheE2 (endFact 2 vLowPhi vLowPsi vLowT2) :=
  box_done (n:=240) (grid_append (x:=120) (y:=120) (grid_append (x:=56) (y:=64) (grid_append (x:=24) (y:=32) (grid_append (x:=8) (y:=16) tableE2_0 (grid_append (x:=8) (y:=8) tableE2_8 tableE2_16)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE2_24 tableE2_32) (grid_append (x:=8) (y:=8) tableE2_40 tableE2_48))) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE2_56 tableE2_64) (grid_append (x:=8) (y:=8) tableE2_72 tableE2_80)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE2_88 tableE2_96) (grid_append (x:=8) (y:=8) tableE2_104 tableE2_112)))) (grid_append (x:=56) (y:=64) (grid_append (x:=24) (y:=32) (grid_append (x:=8) (y:=16) tableE2_120 (grid_append (x:=8) (y:=8) tableE2_128 tableE2_136)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE2_144 tableE2_152) (grid_append (x:=8) (y:=8) tableE2_160 tableE2_168))) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE2_176 tableE2_184) (grid_append (x:=8) (y:=8) tableE2_192 tableE2_200)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE2_208 tableE2_216) (grid_append (x:=8) (y:=8) tableE2_224 tableE2_232))))) rfl


theorem boundE2 : EndTable 2 cacheE2 :=
  end_check 2 vLowPhi vLowPsi cacheE2 vLowT2 seedLowPhi seedLowPsi (left_consume 2 vLowT2 evaluateLow2) tableE2

end EdenTri.Raw
#print axioms EdenTri.Raw.tableE2
#print axioms EdenTri.Raw.boundE2
