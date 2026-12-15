import TiltDB
import TiltImport
import Zone0513
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1026

private noncomputable def pk4104 : Packet EdenMoment.prices 4104 Bundle0513.v0 :=
  witness% EdenMoment.prices 4104 Zone513.valid0 Bundle0513.v0
private theorem check4104 : test 4104 Bundle0513.v0 (EdenMoment.prices 4104) pk4104.result = true := by decide +kernel
theorem ok4104 : Done EdenMoment.prices 4104 := ⟨Bundle0513.v0,pk4104,check4104⟩

private noncomputable def pk4105 : Packet EdenMoment.prices 4105 Bundle0513.v1 :=
  witness% EdenMoment.prices 4105 Zone513.valid1 Bundle0513.v1
private theorem check4105 : test 4105 Bundle0513.v1 (EdenMoment.prices 4105) pk4105.result = true := by decide +kernel
theorem ok4105 : Done EdenMoment.prices 4105 := ⟨Bundle0513.v1,pk4105,check4105⟩

private noncomputable def pk4106 : Packet EdenMoment.prices 4106 Bundle0513.v2 :=
  witness% EdenMoment.prices 4106 Zone513.valid2 Bundle0513.v2
private theorem check4106 : test 4106 Bundle0513.v2 (EdenMoment.prices 4106) pk4106.result = true := by decide +kernel
theorem ok4106 : Done EdenMoment.prices 4106 := ⟨Bundle0513.v2,pk4106,check4106⟩

private noncomputable def pk4107 : Packet EdenMoment.prices 4107 Bundle0513.v3 :=
  witness% EdenMoment.prices 4107 Zone513.valid3 Bundle0513.v3
private theorem check4107 : test 4107 Bundle0513.v3 (EdenMoment.prices 4107) pk4107.result = true := by decide +kernel
theorem ok4107 : Done EdenMoment.prices 4107 := ⟨Bundle0513.v3,pk4107,check4107⟩
theorem ready : Complete prices 4104 4108 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4104) (EdenMoment.single ok4105)) (EdenMoment.merge (EdenMoment.single ok4106) (EdenMoment.single ok4107)))
end TiltSeg1026
#print axioms TiltSeg1026.ready
