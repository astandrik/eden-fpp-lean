import TiltDB
import TiltImport
import Zone0397
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0795

private noncomputable def pk3180 : Packet EdenMoment.prices 3180 Bundle0397.v4 :=
  witness% EdenMoment.prices 3180 Zone397.valid4 Bundle0397.v4
private theorem check3180 : test 3180 Bundle0397.v4 (EdenMoment.prices 3180) pk3180.result = true := by decide +kernel
theorem ok3180 : Done EdenMoment.prices 3180 := ⟨Bundle0397.v4,pk3180,check3180⟩

private noncomputable def pk3181 : Packet EdenMoment.prices 3181 Bundle0397.v5 :=
  witness% EdenMoment.prices 3181 Zone397.valid5 Bundle0397.v5
private theorem check3181 : test 3181 Bundle0397.v5 (EdenMoment.prices 3181) pk3181.result = true := by decide +kernel
theorem ok3181 : Done EdenMoment.prices 3181 := ⟨Bundle0397.v5,pk3181,check3181⟩

private noncomputable def pk3182 : Packet EdenMoment.prices 3182 Bundle0397.v6 :=
  witness% EdenMoment.prices 3182 Zone397.valid6 Bundle0397.v6
private theorem check3182 : test 3182 Bundle0397.v6 (EdenMoment.prices 3182) pk3182.result = true := by decide +kernel
theorem ok3182 : Done EdenMoment.prices 3182 := ⟨Bundle0397.v6,pk3182,check3182⟩

private noncomputable def pk3183 : Packet EdenMoment.prices 3183 Bundle0397.v7 :=
  witness% EdenMoment.prices 3183 Zone397.valid7 Bundle0397.v7
private theorem check3183 : test 3183 Bundle0397.v7 (EdenMoment.prices 3183) pk3183.result = true := by decide +kernel
theorem ok3183 : Done EdenMoment.prices 3183 := ⟨Bundle0397.v7,pk3183,check3183⟩
theorem ready : Complete prices 3180 3184 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3180) (EdenMoment.single ok3181)) (EdenMoment.merge (EdenMoment.single ok3182) (EdenMoment.single ok3183)))
end TiltSeg0795
#print axioms TiltSeg0795.ready
