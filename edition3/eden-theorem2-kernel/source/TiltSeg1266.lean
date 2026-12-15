import TiltDB
import TiltImport
import Zone0633
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1266

private noncomputable def pk5064 : Packet EdenMoment.prices 5064 Bundle0633.v0 :=
  witness% EdenMoment.prices 5064 Zone633.valid0 Bundle0633.v0
private theorem check5064 : test 5064 Bundle0633.v0 (EdenMoment.prices 5064) pk5064.result = true := by decide +kernel
theorem ok5064 : Done EdenMoment.prices 5064 := ⟨Bundle0633.v0,pk5064,check5064⟩

private noncomputable def pk5065 : Packet EdenMoment.prices 5065 Bundle0633.v1 :=
  witness% EdenMoment.prices 5065 Zone633.valid1 Bundle0633.v1
private theorem check5065 : test 5065 Bundle0633.v1 (EdenMoment.prices 5065) pk5065.result = true := by decide +kernel
theorem ok5065 : Done EdenMoment.prices 5065 := ⟨Bundle0633.v1,pk5065,check5065⟩

private noncomputable def pk5066 : Packet EdenMoment.prices 5066 Bundle0633.v2 :=
  witness% EdenMoment.prices 5066 Zone633.valid2 Bundle0633.v2
private theorem check5066 : test 5066 Bundle0633.v2 (EdenMoment.prices 5066) pk5066.result = true := by decide +kernel
theorem ok5066 : Done EdenMoment.prices 5066 := ⟨Bundle0633.v2,pk5066,check5066⟩

private noncomputable def pk5067 : Packet EdenMoment.prices 5067 Bundle0633.v3 :=
  witness% EdenMoment.prices 5067 Zone633.valid3 Bundle0633.v3
private theorem check5067 : test 5067 Bundle0633.v3 (EdenMoment.prices 5067) pk5067.result = true := by decide +kernel
theorem ok5067 : Done EdenMoment.prices 5067 := ⟨Bundle0633.v3,pk5067,check5067⟩
theorem ready : Complete prices 5064 5068 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5064) (EdenMoment.single ok5065)) (EdenMoment.merge (EdenMoment.single ok5066) (EdenMoment.single ok5067)))
end TiltSeg1266
#print axioms TiltSeg1266.ready
