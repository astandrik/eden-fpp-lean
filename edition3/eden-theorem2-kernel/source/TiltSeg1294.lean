import TiltDB
import TiltImport
import Zone0647
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1294

private noncomputable def pk5176 : Packet EdenMoment.prices 5176 Bundle0647.v0 :=
  witness% EdenMoment.prices 5176 Zone647.valid0 Bundle0647.v0
private theorem check5176 : test 5176 Bundle0647.v0 (EdenMoment.prices 5176) pk5176.result = true := by decide +kernel
theorem ok5176 : Done EdenMoment.prices 5176 := ⟨Bundle0647.v0,pk5176,check5176⟩

private noncomputable def pk5177 : Packet EdenMoment.prices 5177 Bundle0647.v1 :=
  witness% EdenMoment.prices 5177 Zone647.valid1 Bundle0647.v1
private theorem check5177 : test 5177 Bundle0647.v1 (EdenMoment.prices 5177) pk5177.result = true := by decide +kernel
theorem ok5177 : Done EdenMoment.prices 5177 := ⟨Bundle0647.v1,pk5177,check5177⟩

private noncomputable def pk5178 : Packet EdenMoment.prices 5178 Bundle0647.v2 :=
  witness% EdenMoment.prices 5178 Zone647.valid2 Bundle0647.v2
private theorem check5178 : test 5178 Bundle0647.v2 (EdenMoment.prices 5178) pk5178.result = true := by decide +kernel
theorem ok5178 : Done EdenMoment.prices 5178 := ⟨Bundle0647.v2,pk5178,check5178⟩

private noncomputable def pk5179 : Packet EdenMoment.prices 5179 Bundle0647.v3 :=
  witness% EdenMoment.prices 5179 Zone647.valid3 Bundle0647.v3
private theorem check5179 : test 5179 Bundle0647.v3 (EdenMoment.prices 5179) pk5179.result = true := by decide +kernel
theorem ok5179 : Done EdenMoment.prices 5179 := ⟨Bundle0647.v3,pk5179,check5179⟩
theorem ready : Complete prices 5176 5180 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5176) (EdenMoment.single ok5177)) (EdenMoment.merge (EdenMoment.single ok5178) (EdenMoment.single ok5179)))
end TiltSeg1294
#print axioms TiltSeg1294.ready
