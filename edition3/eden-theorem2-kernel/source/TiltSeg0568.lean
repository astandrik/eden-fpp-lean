import TiltDB
import TiltImport
import Zone0284
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0568

private noncomputable def pk2272 : Packet EdenMoment.prices 2272 Bundle0284.v0 :=
  witness% EdenMoment.prices 2272 Zone284.valid0 Bundle0284.v0
private theorem check2272 : test 2272 Bundle0284.v0 (EdenMoment.prices 2272) pk2272.result = true := by decide +kernel
theorem ok2272 : Done EdenMoment.prices 2272 := ⟨Bundle0284.v0,pk2272,check2272⟩

private noncomputable def pk2273 : Packet EdenMoment.prices 2273 Bundle0284.v1 :=
  witness% EdenMoment.prices 2273 Zone284.valid1 Bundle0284.v1
private theorem check2273 : test 2273 Bundle0284.v1 (EdenMoment.prices 2273) pk2273.result = true := by decide +kernel
theorem ok2273 : Done EdenMoment.prices 2273 := ⟨Bundle0284.v1,pk2273,check2273⟩

private noncomputable def pk2274 : Packet EdenMoment.prices 2274 Bundle0284.v2 :=
  witness% EdenMoment.prices 2274 Zone284.valid2 Bundle0284.v2
private theorem check2274 : test 2274 Bundle0284.v2 (EdenMoment.prices 2274) pk2274.result = true := by decide +kernel
theorem ok2274 : Done EdenMoment.prices 2274 := ⟨Bundle0284.v2,pk2274,check2274⟩

private noncomputable def pk2275 : Packet EdenMoment.prices 2275 Bundle0284.v3 :=
  witness% EdenMoment.prices 2275 Zone284.valid3 Bundle0284.v3
private theorem check2275 : test 2275 Bundle0284.v3 (EdenMoment.prices 2275) pk2275.result = true := by decide +kernel
theorem ok2275 : Done EdenMoment.prices 2275 := ⟨Bundle0284.v3,pk2275,check2275⟩
theorem ready : Complete prices 2272 2276 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2272) (EdenMoment.single ok2273)) (EdenMoment.merge (EdenMoment.single ok2274) (EdenMoment.single ok2275)))
end TiltSeg0568
#print axioms TiltSeg0568.ready
