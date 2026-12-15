import TiltDB
import TiltImport
import Zone0534
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1068

private noncomputable def pk4272 : Packet EdenMoment.prices 4272 Bundle0534.v0 :=
  witness% EdenMoment.prices 4272 Zone534.valid0 Bundle0534.v0
private theorem check4272 : test 4272 Bundle0534.v0 (EdenMoment.prices 4272) pk4272.result = true := by decide +kernel
theorem ok4272 : Done EdenMoment.prices 4272 := ⟨Bundle0534.v0,pk4272,check4272⟩

private noncomputable def pk4273 : Packet EdenMoment.prices 4273 Bundle0534.v1 :=
  witness% EdenMoment.prices 4273 Zone534.valid1 Bundle0534.v1
private theorem check4273 : test 4273 Bundle0534.v1 (EdenMoment.prices 4273) pk4273.result = true := by decide +kernel
theorem ok4273 : Done EdenMoment.prices 4273 := ⟨Bundle0534.v1,pk4273,check4273⟩

private noncomputable def pk4274 : Packet EdenMoment.prices 4274 Bundle0534.v2 :=
  witness% EdenMoment.prices 4274 Zone534.valid2 Bundle0534.v2
private theorem check4274 : test 4274 Bundle0534.v2 (EdenMoment.prices 4274) pk4274.result = true := by decide +kernel
theorem ok4274 : Done EdenMoment.prices 4274 := ⟨Bundle0534.v2,pk4274,check4274⟩

private noncomputable def pk4275 : Packet EdenMoment.prices 4275 Bundle0534.v3 :=
  witness% EdenMoment.prices 4275 Zone534.valid3 Bundle0534.v3
private theorem check4275 : test 4275 Bundle0534.v3 (EdenMoment.prices 4275) pk4275.result = true := by decide +kernel
theorem ok4275 : Done EdenMoment.prices 4275 := ⟨Bundle0534.v3,pk4275,check4275⟩
theorem ready : Complete prices 4272 4276 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4272) (EdenMoment.single ok4273)) (EdenMoment.merge (EdenMoment.single ok4274) (EdenMoment.single ok4275)))
end TiltSeg1068
#print axioms TiltSeg1068.ready
