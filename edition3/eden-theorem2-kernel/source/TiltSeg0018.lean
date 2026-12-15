import TiltDB
import TiltImport
import Zone0009
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0018

private noncomputable def pk72 : Packet EdenMoment.prices 72 Bundle0009.v0 :=
  witness% EdenMoment.prices 72 Zone9.valid0 Bundle0009.v0
private theorem check72 : test 72 Bundle0009.v0 (EdenMoment.prices 72) pk72.result = true := by decide +kernel
theorem ok72 : Done EdenMoment.prices 72 := ⟨Bundle0009.v0,pk72,check72⟩

private noncomputable def pk73 : Packet EdenMoment.prices 73 Bundle0009.v1 :=
  witness% EdenMoment.prices 73 Zone9.valid1 Bundle0009.v1
private theorem check73 : test 73 Bundle0009.v1 (EdenMoment.prices 73) pk73.result = true := by decide +kernel
theorem ok73 : Done EdenMoment.prices 73 := ⟨Bundle0009.v1,pk73,check73⟩

private noncomputable def pk74 : Packet EdenMoment.prices 74 Bundle0009.v2 :=
  witness% EdenMoment.prices 74 Zone9.valid2 Bundle0009.v2
private theorem check74 : test 74 Bundle0009.v2 (EdenMoment.prices 74) pk74.result = true := by decide +kernel
theorem ok74 : Done EdenMoment.prices 74 := ⟨Bundle0009.v2,pk74,check74⟩

private noncomputable def pk75 : Packet EdenMoment.prices 75 Bundle0009.v3 :=
  witness% EdenMoment.prices 75 Zone9.valid3 Bundle0009.v3
private theorem check75 : test 75 Bundle0009.v3 (EdenMoment.prices 75) pk75.result = true := by decide +kernel
theorem ok75 : Done EdenMoment.prices 75 := ⟨Bundle0009.v3,pk75,check75⟩
theorem ready : Complete prices 72 76 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok72) (EdenMoment.single ok73)) (EdenMoment.merge (EdenMoment.single ok74) (EdenMoment.single ok75)))
end TiltSeg0018
#print axioms TiltSeg0018.ready
