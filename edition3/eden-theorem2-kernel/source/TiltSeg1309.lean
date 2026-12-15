import TiltDB
import TiltImport
import Zone0654
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1309

private noncomputable def pk5236 : Packet EdenMoment.prices 5236 Bundle0654.v4 :=
  witness% EdenMoment.prices 5236 Zone654.valid4 Bundle0654.v4
private theorem check5236 : test 5236 Bundle0654.v4 (EdenMoment.prices 5236) pk5236.result = true := by decide +kernel
theorem ok5236 : Done EdenMoment.prices 5236 := ⟨Bundle0654.v4,pk5236,check5236⟩

private noncomputable def pk5237 : Packet EdenMoment.prices 5237 Bundle0654.v5 :=
  witness% EdenMoment.prices 5237 Zone654.valid5 Bundle0654.v5
private theorem check5237 : test 5237 Bundle0654.v5 (EdenMoment.prices 5237) pk5237.result = true := by decide +kernel
theorem ok5237 : Done EdenMoment.prices 5237 := ⟨Bundle0654.v5,pk5237,check5237⟩

private noncomputable def pk5238 : Packet EdenMoment.prices 5238 Bundle0654.v6 :=
  witness% EdenMoment.prices 5238 Zone654.valid6 Bundle0654.v6
private theorem check5238 : test 5238 Bundle0654.v6 (EdenMoment.prices 5238) pk5238.result = true := by decide +kernel
theorem ok5238 : Done EdenMoment.prices 5238 := ⟨Bundle0654.v6,pk5238,check5238⟩

private noncomputable def pk5239 : Packet EdenMoment.prices 5239 Bundle0654.v7 :=
  witness% EdenMoment.prices 5239 Zone654.valid7 Bundle0654.v7
private theorem check5239 : test 5239 Bundle0654.v7 (EdenMoment.prices 5239) pk5239.result = true := by decide +kernel
theorem ok5239 : Done EdenMoment.prices 5239 := ⟨Bundle0654.v7,pk5239,check5239⟩
theorem ready : Complete prices 5236 5240 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5236) (EdenMoment.single ok5237)) (EdenMoment.merge (EdenMoment.single ok5238) (EdenMoment.single ok5239)))
end TiltSeg1309
#print axioms TiltSeg1309.ready
