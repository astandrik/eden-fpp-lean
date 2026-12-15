import TiltDB
import TiltImport
import Zone0649
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1298

private noncomputable def pk5192 : Packet EdenMoment.prices 5192 Bundle0649.v0 :=
  witness% EdenMoment.prices 5192 Zone649.valid0 Bundle0649.v0
private theorem check5192 : test 5192 Bundle0649.v0 (EdenMoment.prices 5192) pk5192.result = true := by decide +kernel
theorem ok5192 : Done EdenMoment.prices 5192 := ⟨Bundle0649.v0,pk5192,check5192⟩

private noncomputable def pk5193 : Packet EdenMoment.prices 5193 Bundle0649.v1 :=
  witness% EdenMoment.prices 5193 Zone649.valid1 Bundle0649.v1
private theorem check5193 : test 5193 Bundle0649.v1 (EdenMoment.prices 5193) pk5193.result = true := by decide +kernel
theorem ok5193 : Done EdenMoment.prices 5193 := ⟨Bundle0649.v1,pk5193,check5193⟩

private noncomputable def pk5194 : Packet EdenMoment.prices 5194 Bundle0649.v2 :=
  witness% EdenMoment.prices 5194 Zone649.valid2 Bundle0649.v2
private theorem check5194 : test 5194 Bundle0649.v2 (EdenMoment.prices 5194) pk5194.result = true := by decide +kernel
theorem ok5194 : Done EdenMoment.prices 5194 := ⟨Bundle0649.v2,pk5194,check5194⟩

private noncomputable def pk5195 : Packet EdenMoment.prices 5195 Bundle0649.v3 :=
  witness% EdenMoment.prices 5195 Zone649.valid3 Bundle0649.v3
private theorem check5195 : test 5195 Bundle0649.v3 (EdenMoment.prices 5195) pk5195.result = true := by decide +kernel
theorem ok5195 : Done EdenMoment.prices 5195 := ⟨Bundle0649.v3,pk5195,check5195⟩
theorem ready : Complete prices 5192 5196 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5192) (EdenMoment.single ok5193)) (EdenMoment.merge (EdenMoment.single ok5194) (EdenMoment.single ok5195)))
end TiltSeg1298
#print axioms TiltSeg1298.ready
