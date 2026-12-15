import TiltDB
import TiltImport
import Zone0397
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0794

private noncomputable def pk3176 : Packet EdenMoment.prices 3176 Bundle0397.v0 :=
  witness% EdenMoment.prices 3176 Zone397.valid0 Bundle0397.v0
private theorem check3176 : test 3176 Bundle0397.v0 (EdenMoment.prices 3176) pk3176.result = true := by decide +kernel
theorem ok3176 : Done EdenMoment.prices 3176 := ⟨Bundle0397.v0,pk3176,check3176⟩

private noncomputable def pk3177 : Packet EdenMoment.prices 3177 Bundle0397.v1 :=
  witness% EdenMoment.prices 3177 Zone397.valid1 Bundle0397.v1
private theorem check3177 : test 3177 Bundle0397.v1 (EdenMoment.prices 3177) pk3177.result = true := by decide +kernel
theorem ok3177 : Done EdenMoment.prices 3177 := ⟨Bundle0397.v1,pk3177,check3177⟩

private noncomputable def pk3178 : Packet EdenMoment.prices 3178 Bundle0397.v2 :=
  witness% EdenMoment.prices 3178 Zone397.valid2 Bundle0397.v2
private theorem check3178 : test 3178 Bundle0397.v2 (EdenMoment.prices 3178) pk3178.result = true := by decide +kernel
theorem ok3178 : Done EdenMoment.prices 3178 := ⟨Bundle0397.v2,pk3178,check3178⟩

private noncomputable def pk3179 : Packet EdenMoment.prices 3179 Bundle0397.v3 :=
  witness% EdenMoment.prices 3179 Zone397.valid3 Bundle0397.v3
private theorem check3179 : test 3179 Bundle0397.v3 (EdenMoment.prices 3179) pk3179.result = true := by decide +kernel
theorem ok3179 : Done EdenMoment.prices 3179 := ⟨Bundle0397.v3,pk3179,check3179⟩
theorem ready : Complete prices 3176 3180 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3176) (EdenMoment.single ok3177)) (EdenMoment.merge (EdenMoment.single ok3178) (EdenMoment.single ok3179)))
end TiltSeg0794
#print axioms TiltSeg0794.ready
