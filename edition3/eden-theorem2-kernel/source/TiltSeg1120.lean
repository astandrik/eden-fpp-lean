import TiltDB
import TiltImport
import Zone0560
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1120

private noncomputable def pk4480 : Packet EdenMoment.prices 4480 Bundle0560.v0 :=
  witness% EdenMoment.prices 4480 Zone560.valid0 Bundle0560.v0
private theorem check4480 : test 4480 Bundle0560.v0 (EdenMoment.prices 4480) pk4480.result = true := by decide +kernel
theorem ok4480 : Done EdenMoment.prices 4480 := ⟨Bundle0560.v0,pk4480,check4480⟩

private noncomputable def pk4481 : Packet EdenMoment.prices 4481 Bundle0560.v1 :=
  witness% EdenMoment.prices 4481 Zone560.valid1 Bundle0560.v1
private theorem check4481 : test 4481 Bundle0560.v1 (EdenMoment.prices 4481) pk4481.result = true := by decide +kernel
theorem ok4481 : Done EdenMoment.prices 4481 := ⟨Bundle0560.v1,pk4481,check4481⟩

private noncomputable def pk4482 : Packet EdenMoment.prices 4482 Bundle0560.v2 :=
  witness% EdenMoment.prices 4482 Zone560.valid2 Bundle0560.v2
private theorem check4482 : test 4482 Bundle0560.v2 (EdenMoment.prices 4482) pk4482.result = true := by decide +kernel
theorem ok4482 : Done EdenMoment.prices 4482 := ⟨Bundle0560.v2,pk4482,check4482⟩

private noncomputable def pk4483 : Packet EdenMoment.prices 4483 Bundle0560.v3 :=
  witness% EdenMoment.prices 4483 Zone560.valid3 Bundle0560.v3
private theorem check4483 : test 4483 Bundle0560.v3 (EdenMoment.prices 4483) pk4483.result = true := by decide +kernel
theorem ok4483 : Done EdenMoment.prices 4483 := ⟨Bundle0560.v3,pk4483,check4483⟩
theorem ready : Complete prices 4480 4484 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4480) (EdenMoment.single ok4481)) (EdenMoment.merge (EdenMoment.single ok4482) (EdenMoment.single ok4483)))
end TiltSeg1120
#print axioms TiltSeg1120.ready
