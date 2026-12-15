import TiltDB
import TiltImport
import Zone0719
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1438

private noncomputable def pk5752 : Packet EdenMoment.prices 5752 Bundle0719.v0 :=
  witness% EdenMoment.prices 5752 Zone719.valid0 Bundle0719.v0
private theorem check5752 : test 5752 Bundle0719.v0 (EdenMoment.prices 5752) pk5752.result = true := by decide +kernel
theorem ok5752 : Done EdenMoment.prices 5752 := ⟨Bundle0719.v0,pk5752,check5752⟩

private noncomputable def pk5753 : Packet EdenMoment.prices 5753 Bundle0719.v1 :=
  witness% EdenMoment.prices 5753 Zone719.valid1 Bundle0719.v1
private theorem check5753 : test 5753 Bundle0719.v1 (EdenMoment.prices 5753) pk5753.result = true := by decide +kernel
theorem ok5753 : Done EdenMoment.prices 5753 := ⟨Bundle0719.v1,pk5753,check5753⟩

private noncomputable def pk5754 : Packet EdenMoment.prices 5754 Bundle0719.v2 :=
  witness% EdenMoment.prices 5754 Zone719.valid2 Bundle0719.v2
private theorem check5754 : test 5754 Bundle0719.v2 (EdenMoment.prices 5754) pk5754.result = true := by decide +kernel
theorem ok5754 : Done EdenMoment.prices 5754 := ⟨Bundle0719.v2,pk5754,check5754⟩

private noncomputable def pk5755 : Packet EdenMoment.prices 5755 Bundle0719.v3 :=
  witness% EdenMoment.prices 5755 Zone719.valid3 Bundle0719.v3
private theorem check5755 : test 5755 Bundle0719.v3 (EdenMoment.prices 5755) pk5755.result = true := by decide +kernel
theorem ok5755 : Done EdenMoment.prices 5755 := ⟨Bundle0719.v3,pk5755,check5755⟩
theorem ready : Complete prices 5752 5756 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5752) (EdenMoment.single ok5753)) (EdenMoment.merge (EdenMoment.single ok5754) (EdenMoment.single ok5755)))
end TiltSeg1438
#print axioms TiltSeg1438.ready
