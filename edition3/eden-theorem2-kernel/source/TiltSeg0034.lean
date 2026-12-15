import TiltDB
import TiltImport
import Zone0017
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0034

private noncomputable def pk136 : Packet EdenMoment.prices 136 Bundle0017.v0 :=
  witness% EdenMoment.prices 136 Zone17.valid0 Bundle0017.v0
private theorem check136 : test 136 Bundle0017.v0 (EdenMoment.prices 136) pk136.result = true := by decide +kernel
theorem ok136 : Done EdenMoment.prices 136 := ⟨Bundle0017.v0,pk136,check136⟩

private noncomputable def pk137 : Packet EdenMoment.prices 137 Bundle0017.v1 :=
  witness% EdenMoment.prices 137 Zone17.valid1 Bundle0017.v1
private theorem check137 : test 137 Bundle0017.v1 (EdenMoment.prices 137) pk137.result = true := by decide +kernel
theorem ok137 : Done EdenMoment.prices 137 := ⟨Bundle0017.v1,pk137,check137⟩

private noncomputable def pk138 : Packet EdenMoment.prices 138 Bundle0017.v2 :=
  witness% EdenMoment.prices 138 Zone17.valid2 Bundle0017.v2
private theorem check138 : test 138 Bundle0017.v2 (EdenMoment.prices 138) pk138.result = true := by decide +kernel
theorem ok138 : Done EdenMoment.prices 138 := ⟨Bundle0017.v2,pk138,check138⟩

private noncomputable def pk139 : Packet EdenMoment.prices 139 Bundle0017.v3 :=
  witness% EdenMoment.prices 139 Zone17.valid3 Bundle0017.v3
private theorem check139 : test 139 Bundle0017.v3 (EdenMoment.prices 139) pk139.result = true := by decide +kernel
theorem ok139 : Done EdenMoment.prices 139 := ⟨Bundle0017.v3,pk139,check139⟩
theorem ready : Complete prices 136 140 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok136) (EdenMoment.single ok137)) (EdenMoment.merge (EdenMoment.single ok138) (EdenMoment.single ok139)))
end TiltSeg0034
#print axioms TiltSeg0034.ready
