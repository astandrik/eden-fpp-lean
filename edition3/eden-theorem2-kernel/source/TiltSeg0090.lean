import TiltDB
import TiltImport
import Zone0045
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0090

private noncomputable def pk360 : Packet EdenMoment.prices 360 Bundle0045.v0 :=
  witness% EdenMoment.prices 360 Zone45.valid0 Bundle0045.v0
private theorem check360 : test 360 Bundle0045.v0 (EdenMoment.prices 360) pk360.result = true := by decide +kernel
theorem ok360 : Done EdenMoment.prices 360 := ⟨Bundle0045.v0,pk360,check360⟩

private noncomputable def pk361 : Packet EdenMoment.prices 361 Bundle0045.v1 :=
  witness% EdenMoment.prices 361 Zone45.valid1 Bundle0045.v1
private theorem check361 : test 361 Bundle0045.v1 (EdenMoment.prices 361) pk361.result = true := by decide +kernel
theorem ok361 : Done EdenMoment.prices 361 := ⟨Bundle0045.v1,pk361,check361⟩

private noncomputable def pk362 : Packet EdenMoment.prices 362 Bundle0045.v2 :=
  witness% EdenMoment.prices 362 Zone45.valid2 Bundle0045.v2
private theorem check362 : test 362 Bundle0045.v2 (EdenMoment.prices 362) pk362.result = true := by decide +kernel
theorem ok362 : Done EdenMoment.prices 362 := ⟨Bundle0045.v2,pk362,check362⟩

private noncomputable def pk363 : Packet EdenMoment.prices 363 Bundle0045.v3 :=
  witness% EdenMoment.prices 363 Zone45.valid3 Bundle0045.v3
private theorem check363 : test 363 Bundle0045.v3 (EdenMoment.prices 363) pk363.result = true := by decide +kernel
theorem ok363 : Done EdenMoment.prices 363 := ⟨Bundle0045.v3,pk363,check363⟩
theorem ready : Complete prices 360 364 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok360) (EdenMoment.single ok361)) (EdenMoment.merge (EdenMoment.single ok362) (EdenMoment.single ok363)))
end TiltSeg0090
#print axioms TiltSeg0090.ready
