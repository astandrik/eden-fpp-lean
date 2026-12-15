import TiltDB
import TiltImport
import Zone0294
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0588

private noncomputable def pk2352 : Packet EdenMoment.prices 2352 Bundle0294.v0 :=
  witness% EdenMoment.prices 2352 Zone294.valid0 Bundle0294.v0
private theorem check2352 : test 2352 Bundle0294.v0 (EdenMoment.prices 2352) pk2352.result = true := by decide +kernel
theorem ok2352 : Done EdenMoment.prices 2352 := ⟨Bundle0294.v0,pk2352,check2352⟩

private noncomputable def pk2353 : Packet EdenMoment.prices 2353 Bundle0294.v1 :=
  witness% EdenMoment.prices 2353 Zone294.valid1 Bundle0294.v1
private theorem check2353 : test 2353 Bundle0294.v1 (EdenMoment.prices 2353) pk2353.result = true := by decide +kernel
theorem ok2353 : Done EdenMoment.prices 2353 := ⟨Bundle0294.v1,pk2353,check2353⟩

private noncomputable def pk2354 : Packet EdenMoment.prices 2354 Bundle0294.v2 :=
  witness% EdenMoment.prices 2354 Zone294.valid2 Bundle0294.v2
private theorem check2354 : test 2354 Bundle0294.v2 (EdenMoment.prices 2354) pk2354.result = true := by decide +kernel
theorem ok2354 : Done EdenMoment.prices 2354 := ⟨Bundle0294.v2,pk2354,check2354⟩

private noncomputable def pk2355 : Packet EdenMoment.prices 2355 Bundle0294.v3 :=
  witness% EdenMoment.prices 2355 Zone294.valid3 Bundle0294.v3
private theorem check2355 : test 2355 Bundle0294.v3 (EdenMoment.prices 2355) pk2355.result = true := by decide +kernel
theorem ok2355 : Done EdenMoment.prices 2355 := ⟨Bundle0294.v3,pk2355,check2355⟩
theorem ready : Complete prices 2352 2356 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2352) (EdenMoment.single ok2353)) (EdenMoment.merge (EdenMoment.single ok2354) (EdenMoment.single ok2355)))
end TiltSeg0588
#print axioms TiltSeg0588.ready
