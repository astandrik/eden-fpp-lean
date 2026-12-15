import TiltDB
import TiltImport
import Zone0385
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0770

private noncomputable def pk3080 : Packet EdenMoment.prices 3080 Bundle0385.v0 :=
  witness% EdenMoment.prices 3080 Zone385.valid0 Bundle0385.v0
private theorem check3080 : test 3080 Bundle0385.v0 (EdenMoment.prices 3080) pk3080.result = true := by decide +kernel
theorem ok3080 : Done EdenMoment.prices 3080 := ⟨Bundle0385.v0,pk3080,check3080⟩

private noncomputable def pk3081 : Packet EdenMoment.prices 3081 Bundle0385.v1 :=
  witness% EdenMoment.prices 3081 Zone385.valid1 Bundle0385.v1
private theorem check3081 : test 3081 Bundle0385.v1 (EdenMoment.prices 3081) pk3081.result = true := by decide +kernel
theorem ok3081 : Done EdenMoment.prices 3081 := ⟨Bundle0385.v1,pk3081,check3081⟩

private noncomputable def pk3082 : Packet EdenMoment.prices 3082 Bundle0385.v2 :=
  witness% EdenMoment.prices 3082 Zone385.valid2 Bundle0385.v2
private theorem check3082 : test 3082 Bundle0385.v2 (EdenMoment.prices 3082) pk3082.result = true := by decide +kernel
theorem ok3082 : Done EdenMoment.prices 3082 := ⟨Bundle0385.v2,pk3082,check3082⟩

private noncomputable def pk3083 : Packet EdenMoment.prices 3083 Bundle0385.v3 :=
  witness% EdenMoment.prices 3083 Zone385.valid3 Bundle0385.v3
private theorem check3083 : test 3083 Bundle0385.v3 (EdenMoment.prices 3083) pk3083.result = true := by decide +kernel
theorem ok3083 : Done EdenMoment.prices 3083 := ⟨Bundle0385.v3,pk3083,check3083⟩
theorem ready : Complete prices 3080 3084 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3080) (EdenMoment.single ok3081)) (EdenMoment.merge (EdenMoment.single ok3082) (EdenMoment.single ok3083)))
end TiltSeg0770
#print axioms TiltSeg0770.ready
