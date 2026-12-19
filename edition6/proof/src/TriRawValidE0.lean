import TriRawEval
import TriRawCheckedLowPhi
import TriRawCheckedLowPsi
import TriRawPreT0

namespace EdenTri.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem tableE0_0 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 0 8 = true := by decide +kernel

theorem tableE0_8 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 8 8 = true := by decide +kernel

theorem tableE0_16 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 16 8 = true := by decide +kernel

theorem tableE0_24 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 24 8 = true := by decide +kernel

theorem tableE0_32 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 32 8 = true := by decide +kernel

theorem tableE0_40 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 40 8 = true := by decide +kernel

theorem tableE0_48 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 48 8 = true := by decide +kernel

theorem tableE0_56 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 56 8 = true := by decide +kernel

theorem tableE0_64 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 64 8 = true := by decide +kernel

theorem tableE0_72 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 72 8 = true := by decide +kernel

theorem tableE0_80 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 80 8 = true := by decide +kernel

theorem tableE0_88 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 88 8 = true := by decide +kernel

theorem tableE0_96 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 96 8 = true := by decide +kernel

theorem tableE0_104 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 104 8 = true := by decide +kernel

theorem tableE0_112 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 112 8 = true := by decide +kernel

theorem tableE0_120 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 120 8 = true := by decide +kernel

theorem tableE0_128 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 128 8 = true := by decide +kernel

theorem tableE0_136 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 136 8 = true := by decide +kernel

theorem tableE0_144 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 144 8 = true := by decide +kernel

theorem tableE0_152 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 152 8 = true := by decide +kernel

theorem tableE0_160 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 160 8 = true := by decide +kernel

theorem tableE0_168 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 168 8 = true := by decide +kernel

theorem tableE0_176 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 176 8 = true := by decide +kernel

theorem tableE0_184 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 184 8 = true := by decide +kernel

theorem tableE0_192 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 192 8 = true := by decide +kernel

theorem tableE0_200 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 200 8 = true := by decide +kernel

theorem tableE0_208 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 208 8 = true := by decide +kernel

theorem tableE0_216 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 216 8 = true := by decide +kernel

theorem tableE0_224 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 224 8 = true := by decide +kernel

theorem tableE0_232 : gridCheck (-29) cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) 232 8 = true := by decide +kernel

theorem tableE0 : Boxed (-29) 30 cacheE0 (endFact 0 vLowPhi vLowPsi vLowT0) :=
  box_done (n:=240) (grid_append (x:=120) (y:=120) (grid_append (x:=56) (y:=64) (grid_append (x:=24) (y:=32) (grid_append (x:=8) (y:=16) tableE0_0 (grid_append (x:=8) (y:=8) tableE0_8 tableE0_16)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE0_24 tableE0_32) (grid_append (x:=8) (y:=8) tableE0_40 tableE0_48))) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE0_56 tableE0_64) (grid_append (x:=8) (y:=8) tableE0_72 tableE0_80)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE0_88 tableE0_96) (grid_append (x:=8) (y:=8) tableE0_104 tableE0_112)))) (grid_append (x:=56) (y:=64) (grid_append (x:=24) (y:=32) (grid_append (x:=8) (y:=16) tableE0_120 (grid_append (x:=8) (y:=8) tableE0_128 tableE0_136)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE0_144 tableE0_152) (grid_append (x:=8) (y:=8) tableE0_160 tableE0_168))) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE0_176 tableE0_184) (grid_append (x:=8) (y:=8) tableE0_192 tableE0_200)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE0_208 tableE0_216) (grid_append (x:=8) (y:=8) tableE0_224 tableE0_232))))) rfl


theorem boundE0 : EndTable 0 cacheE0 :=
  end_check 0 vLowPhi vLowPsi cacheE0 vLowT0 seedLowPhi seedLowPsi (left_consume 0 vLowT0 evaluateLow0) tableE0

end EdenTri.Raw
#print axioms EdenTri.Raw.tableE0
#print axioms EdenTri.Raw.boundE0
