import TiltDB
import TiltImport
import Zone0649
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1299

private noncomputable def pk5196 : Packet EdenMoment.prices 5196 Bundle0649.v4 :=
  witness% EdenMoment.prices 5196 Zone649.valid4 Bundle0649.v4
private theorem check5196 : test 5196 Bundle0649.v4 (EdenMoment.prices 5196) pk5196.result = true := by decide +kernel
theorem ok5196 : Done EdenMoment.prices 5196 := ⟨Bundle0649.v4,pk5196,check5196⟩

private noncomputable def pk5197 : Packet EdenMoment.prices 5197 Bundle0649.v5 :=
  witness% EdenMoment.prices 5197 Zone649.valid5 Bundle0649.v5
private theorem check5197 : test 5197 Bundle0649.v5 (EdenMoment.prices 5197) pk5197.result = true := by decide +kernel
theorem ok5197 : Done EdenMoment.prices 5197 := ⟨Bundle0649.v5,pk5197,check5197⟩

private noncomputable def pk5198 : Packet EdenMoment.prices 5198 Bundle0649.v6 :=
  witness% EdenMoment.prices 5198 Zone649.valid6 Bundle0649.v6
private theorem check5198 : test 5198 Bundle0649.v6 (EdenMoment.prices 5198) pk5198.result = true := by decide +kernel
theorem ok5198 : Done EdenMoment.prices 5198 := ⟨Bundle0649.v6,pk5198,check5198⟩

private noncomputable def pk5199 : Packet EdenMoment.prices 5199 Bundle0649.v7 :=
  witness% EdenMoment.prices 5199 Zone649.valid7 Bundle0649.v7
private theorem check5199 : test 5199 Bundle0649.v7 (EdenMoment.prices 5199) pk5199.result = true := by decide +kernel
theorem ok5199 : Done EdenMoment.prices 5199 := ⟨Bundle0649.v7,pk5199,check5199⟩
theorem ready : Complete prices 5196 5200 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5196) (EdenMoment.single ok5197)) (EdenMoment.merge (EdenMoment.single ok5198) (EdenMoment.single ok5199)))
end TiltSeg1299
#print axioms TiltSeg1299.ready
