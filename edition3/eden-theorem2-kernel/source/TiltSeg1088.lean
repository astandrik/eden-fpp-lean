import TiltDB
import TiltImport
import Zone0544
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1088

private noncomputable def pk4352 : Packet EdenMoment.prices 4352 Bundle0544.v0 :=
  witness% EdenMoment.prices 4352 Zone544.valid0 Bundle0544.v0
private theorem check4352 : test 4352 Bundle0544.v0 (EdenMoment.prices 4352) pk4352.result = true := by decide +kernel
theorem ok4352 : Done EdenMoment.prices 4352 := ⟨Bundle0544.v0,pk4352,check4352⟩

private noncomputable def pk4353 : Packet EdenMoment.prices 4353 Bundle0544.v1 :=
  witness% EdenMoment.prices 4353 Zone544.valid1 Bundle0544.v1
private theorem check4353 : test 4353 Bundle0544.v1 (EdenMoment.prices 4353) pk4353.result = true := by decide +kernel
theorem ok4353 : Done EdenMoment.prices 4353 := ⟨Bundle0544.v1,pk4353,check4353⟩

private noncomputable def pk4354 : Packet EdenMoment.prices 4354 Bundle0544.v2 :=
  witness% EdenMoment.prices 4354 Zone544.valid2 Bundle0544.v2
private theorem check4354 : test 4354 Bundle0544.v2 (EdenMoment.prices 4354) pk4354.result = true := by decide +kernel
theorem ok4354 : Done EdenMoment.prices 4354 := ⟨Bundle0544.v2,pk4354,check4354⟩

private noncomputable def pk4355 : Packet EdenMoment.prices 4355 Bundle0544.v3 :=
  witness% EdenMoment.prices 4355 Zone544.valid3 Bundle0544.v3
private theorem check4355 : test 4355 Bundle0544.v3 (EdenMoment.prices 4355) pk4355.result = true := by decide +kernel
theorem ok4355 : Done EdenMoment.prices 4355 := ⟨Bundle0544.v3,pk4355,check4355⟩
theorem ready : Complete prices 4352 4356 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4352) (EdenMoment.single ok4353)) (EdenMoment.merge (EdenMoment.single ok4354) (EdenMoment.single ok4355)))
end TiltSeg1088
#print axioms TiltSeg1088.ready
