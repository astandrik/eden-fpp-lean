import TiltDB
import TiltImport
import Zone0659
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1318

private noncomputable def pk5272 : Packet EdenMoment.prices 5272 Bundle0659.v0 :=
  witness% EdenMoment.prices 5272 Zone659.valid0 Bundle0659.v0
private theorem check5272 : test 5272 Bundle0659.v0 (EdenMoment.prices 5272) pk5272.result = true := by decide +kernel
theorem ok5272 : Done EdenMoment.prices 5272 := ⟨Bundle0659.v0,pk5272,check5272⟩

private noncomputable def pk5273 : Packet EdenMoment.prices 5273 Bundle0659.v1 :=
  witness% EdenMoment.prices 5273 Zone659.valid1 Bundle0659.v1
private theorem check5273 : test 5273 Bundle0659.v1 (EdenMoment.prices 5273) pk5273.result = true := by decide +kernel
theorem ok5273 : Done EdenMoment.prices 5273 := ⟨Bundle0659.v1,pk5273,check5273⟩

private noncomputable def pk5274 : Packet EdenMoment.prices 5274 Bundle0659.v2 :=
  witness% EdenMoment.prices 5274 Zone659.valid2 Bundle0659.v2
private theorem check5274 : test 5274 Bundle0659.v2 (EdenMoment.prices 5274) pk5274.result = true := by decide +kernel
theorem ok5274 : Done EdenMoment.prices 5274 := ⟨Bundle0659.v2,pk5274,check5274⟩

private noncomputable def pk5275 : Packet EdenMoment.prices 5275 Bundle0659.v3 :=
  witness% EdenMoment.prices 5275 Zone659.valid3 Bundle0659.v3
private theorem check5275 : test 5275 Bundle0659.v3 (EdenMoment.prices 5275) pk5275.result = true := by decide +kernel
theorem ok5275 : Done EdenMoment.prices 5275 := ⟨Bundle0659.v3,pk5275,check5275⟩
theorem ready : Complete prices 5272 5276 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5272) (EdenMoment.single ok5273)) (EdenMoment.merge (EdenMoment.single ok5274) (EdenMoment.single ok5275)))
end TiltSeg1318
#print axioms TiltSeg1318.ready
