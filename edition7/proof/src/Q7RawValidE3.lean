import Q7RawEval
import Q7RawCheckedLowPhi
import Q7RawCheckedLowPsi
import Q7RawPreT3

namespace EdenQuad.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem tableE3_0 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 0 8 = true := by decide +kernel
theorem tableE3_8 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 8 8 = true := by decide +kernel
theorem tableE3_16 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 16 8 = true := by decide +kernel
theorem tableE3_24 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 24 8 = true := by decide +kernel
theorem tableE3_32 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 32 8 = true := by decide +kernel
theorem tableE3_40 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 40 8 = true := by decide +kernel
theorem tableE3_48 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 48 8 = true := by decide +kernel
theorem tableE3_56 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 56 8 = true := by decide +kernel
theorem tableE3_64 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 64 8 = true := by decide +kernel
theorem tableE3_72 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 72 8 = true := by decide +kernel
theorem tableE3_80 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 80 8 = true := by decide +kernel
theorem tableE3_88 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 88 8 = true := by decide +kernel
theorem tableE3_96 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 96 8 = true := by decide +kernel
theorem tableE3_104 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 104 8 = true := by decide +kernel
theorem tableE3_112 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 112 8 = true := by decide +kernel
theorem tableE3_120 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 120 8 = true := by decide +kernel
theorem tableE3_128 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 128 8 = true := by decide +kernel
theorem tableE3_136 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 136 8 = true := by decide +kernel
theorem tableE3_144 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 144 8 = true := by decide +kernel
theorem tableE3_152 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 152 8 = true := by decide +kernel
theorem tableE3_160 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 160 8 = true := by decide +kernel
theorem tableE3_168 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 168 8 = true := by decide +kernel
theorem tableE3_176 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 176 8 = true := by decide +kernel
theorem tableE3_184 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 184 8 = true := by decide +kernel
theorem tableE3_192 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 192 8 = true := by decide +kernel
theorem tableE3_200 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 200 8 = true := by decide +kernel
theorem tableE3_208 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 208 8 = true := by decide +kernel
theorem tableE3_216 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 216 8 = true := by decide +kernel
theorem tableE3_224 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 224 8 = true := by decide +kernel
theorem tableE3_232 : gridCheck (-29) cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) 232 8 = true := by decide +kernel

theorem tableE3 : Boxed (-29) 30 cacheE3 (endFact 3 vLowPhi vLowPsi vLowT3) :=
  box_done (n:=240) (grid_append (x:=120) (y:=120) (grid_append (x:=56) (y:=64) (grid_append (x:=24) (y:=32) (grid_append (x:=8) (y:=16) tableE3_0 (grid_append (x:=8) (y:=8) tableE3_8 tableE3_16)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE3_24 tableE3_32) (grid_append (x:=8) (y:=8) tableE3_40 tableE3_48))) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE3_56 tableE3_64) (grid_append (x:=8) (y:=8) tableE3_72 tableE3_80)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE3_88 tableE3_96) (grid_append (x:=8) (y:=8) tableE3_104 tableE3_112)))) (grid_append (x:=56) (y:=64) (grid_append (x:=24) (y:=32) (grid_append (x:=8) (y:=16) tableE3_120 (grid_append (x:=8) (y:=8) tableE3_128 tableE3_136)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE3_144 tableE3_152) (grid_append (x:=8) (y:=8) tableE3_160 tableE3_168))) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE3_176 tableE3_184) (grid_append (x:=8) (y:=8) tableE3_192 tableE3_200)) (grid_append (x:=16) (y:=16) (grid_append (x:=8) (y:=8) tableE3_208 tableE3_216) (grid_append (x:=8) (y:=8) tableE3_224 tableE3_232))))) rfl

theorem boundE3 : EndTable 3 cacheE3 :=
  end_check 3 vLowPhi vLowPsi cacheE3 vLowT3 seedLowPhi seedLowPsi (left_consume 3 vLowT3 evaluateLow3) tableE3

end EdenQuad.Raw
#print axioms EdenQuad.Raw.tableE3
#print axioms EdenQuad.Raw.boundE3
