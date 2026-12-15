import TiltDB
import TiltImport
import Zone0545
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1090

private noncomputable def pk4360 : Packet EdenMoment.prices 4360 Bundle0545.v0 :=
  witness% EdenMoment.prices 4360 Zone545.valid0 Bundle0545.v0
private theorem check4360 : test 4360 Bundle0545.v0 (EdenMoment.prices 4360) pk4360.result = true := by decide +kernel
theorem ok4360 : Done EdenMoment.prices 4360 := ⟨Bundle0545.v0,pk4360,check4360⟩

private noncomputable def pk4361 : Packet EdenMoment.prices 4361 Bundle0545.v1 :=
  witness% EdenMoment.prices 4361 Zone545.valid1 Bundle0545.v1
private theorem check4361 : test 4361 Bundle0545.v1 (EdenMoment.prices 4361) pk4361.result = true := by decide +kernel
theorem ok4361 : Done EdenMoment.prices 4361 := ⟨Bundle0545.v1,pk4361,check4361⟩

private noncomputable def pk4362 : Packet EdenMoment.prices 4362 Bundle0545.v2 :=
  witness% EdenMoment.prices 4362 Zone545.valid2 Bundle0545.v2
private theorem check4362 : test 4362 Bundle0545.v2 (EdenMoment.prices 4362) pk4362.result = true := by decide +kernel
theorem ok4362 : Done EdenMoment.prices 4362 := ⟨Bundle0545.v2,pk4362,check4362⟩

private noncomputable def pk4363 : Packet EdenMoment.prices 4363 Bundle0545.v3 :=
  witness% EdenMoment.prices 4363 Zone545.valid3 Bundle0545.v3
private theorem check4363 : test 4363 Bundle0545.v3 (EdenMoment.prices 4363) pk4363.result = true := by decide +kernel
theorem ok4363 : Done EdenMoment.prices 4363 := ⟨Bundle0545.v3,pk4363,check4363⟩
theorem ready : Complete prices 4360 4364 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4360) (EdenMoment.single ok4361)) (EdenMoment.merge (EdenMoment.single ok4362) (EdenMoment.single ok4363)))
end TiltSeg1090
#print axioms TiltSeg1090.ready
