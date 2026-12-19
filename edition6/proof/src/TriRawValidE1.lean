import TriRawEval
import TriRawCheckedLowPhi
import TriRawCheckedLowPsi
import TriRawPreT1

namespace EdenTri.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem tableE1_0 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 0 8 = true := by decide +kernel

theorem tableE1_8 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 8 8 = true := by decide +kernel

theorem tableE1_16 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 16 8 = true := by decide +kernel

theorem tableE1_24 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 24 8 = true := by decide +kernel

theorem tableE1_32 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 32 8 = true := by decide +kernel

theorem tableE1_40 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 40 8 = true := by decide +kernel

theorem tableE1_48 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 48 8 = true := by decide +kernel

theorem tableE1_56 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 56 8 = true := by decide +kernel

theorem tableE1_64 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 64 8 = true := by decide +kernel

theorem tableE1_72 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 72 8 = true := by decide +kernel

theorem tableE1_80 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 80 8 = true := by decide +kernel

theorem tableE1_88 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 88 8 = true := by decide +kernel

theorem tableE1_96 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 96 8 = true := by decide +kernel

theorem tableE1_104 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 104 8 = true := by decide +kernel

theorem tableE1_112 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 112 8 = true := by decide +kernel

theorem tableE1_120 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 120 8 = true := by decide +kernel

theorem tableE1_128 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 128 8 = true := by decide +kernel

theorem tableE1_136 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 136 8 = true := by decide +kernel

theorem tableE1_144 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 144 8 = true := by decide +kernel

theorem tableE1_152 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 152 8 = true := by decide +kernel

theorem tableE1_160 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 160 8 = true := by decide +kernel

theorem tableE1_168 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 168 8 = true := by decide +kernel

theorem tableE1_176 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 176 8 = true := by decide +kernel

theorem tableE1_184 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 184 8 = true := by decide +kernel

theorem tableE1_192 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 192 8 = true := by decide +kernel

theorem tableE1_200 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 200 8 = true := by decide +kernel

theorem tableE1_208 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 208 8 = true := by decide +kernel

theorem tableE1_216 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 216 8 = true := by decide +kernel

theorem tableE1_224 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 224 8 = true := by decide +kernel

theorem tableE1_232 : gridCheck (-29) cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) 232 8 = true := by decide +kernel

theorem tableE1 : Boxed (-29) 30 cacheE1 (endFact 1 vLowPhi vLowPsi vLowT1) :=
  box_done (n:=240) (grid_append (x:=120) (y:=120) (grid_append (x:=56) (y:=64) (grid_append (x:=24) (y:=32) (grid_append (x:=8) (y:=16) tableE1_0 (grid_append (x:=8) (y:=8) tableE1_8 tableE1_16)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE1_24 tableE1_32) (grid_append (x:=8) (y:=8) tableE1_40 tableE1_48))) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE1_56 tableE1_64) (grid_append (x:=8) (y:=8) tableE1_72 tableE1_80)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE1_88 tableE1_96) (grid_append (x:=8) (y:=8) tableE1_104 tableE1_112)))) (grid_append (x:=56) (y:=64) (grid_append (x:=24) (y:=32) (grid_append (x:=8) (y:=16) tableE1_120 (grid_append (x:=8) (y:=8) tableE1_128 tableE1_136)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE1_144 tableE1_152) (grid_append (x:=8) (y:=8) tableE1_160 tableE1_168))) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE1_176 tableE1_184) (grid_append (x:=8) (y:=8) tableE1_192 tableE1_200)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE1_208 tableE1_216) (grid_append (x:=8) (y:=8) tableE1_224 tableE1_232))))) rfl


theorem boundE1 : EndTable 1 cacheE1 :=
  end_check 1 vLowPhi vLowPsi cacheE1 vLowT1 seedLowPhi seedLowPsi (left_consume 1 vLowT1 evaluateLow1) tableE1

end EdenTri.Raw
#print axioms EdenTri.Raw.tableE1
#print axioms EdenTri.Raw.boundE1
