import TiltDB
import TiltImport
import Zone0644
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1288

private noncomputable def pk5152 : Packet EdenMoment.prices 5152 Bundle0644.v0 :=
  witness% EdenMoment.prices 5152 Zone644.valid0 Bundle0644.v0
private theorem check5152 : test 5152 Bundle0644.v0 (EdenMoment.prices 5152) pk5152.result = true := by decide +kernel
theorem ok5152 : Done EdenMoment.prices 5152 := ⟨Bundle0644.v0,pk5152,check5152⟩

private noncomputable def pk5153 : Packet EdenMoment.prices 5153 Bundle0644.v1 :=
  witness% EdenMoment.prices 5153 Zone644.valid1 Bundle0644.v1
private theorem check5153 : test 5153 Bundle0644.v1 (EdenMoment.prices 5153) pk5153.result = true := by decide +kernel
theorem ok5153 : Done EdenMoment.prices 5153 := ⟨Bundle0644.v1,pk5153,check5153⟩

private noncomputable def pk5154 : Packet EdenMoment.prices 5154 Bundle0644.v2 :=
  witness% EdenMoment.prices 5154 Zone644.valid2 Bundle0644.v2
private theorem check5154 : test 5154 Bundle0644.v2 (EdenMoment.prices 5154) pk5154.result = true := by decide +kernel
theorem ok5154 : Done EdenMoment.prices 5154 := ⟨Bundle0644.v2,pk5154,check5154⟩

private noncomputable def pk5155 : Packet EdenMoment.prices 5155 Bundle0644.v3 :=
  witness% EdenMoment.prices 5155 Zone644.valid3 Bundle0644.v3
private theorem check5155 : test 5155 Bundle0644.v3 (EdenMoment.prices 5155) pk5155.result = true := by decide +kernel
theorem ok5155 : Done EdenMoment.prices 5155 := ⟨Bundle0644.v3,pk5155,check5155⟩
theorem ready : Complete prices 5152 5156 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5152) (EdenMoment.single ok5153)) (EdenMoment.merge (EdenMoment.single ok5154) (EdenMoment.single ok5155)))
end TiltSeg1288
#print axioms TiltSeg1288.ready
