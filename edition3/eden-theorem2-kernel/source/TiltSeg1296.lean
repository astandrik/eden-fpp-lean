import TiltDB
import TiltImport
import Zone0648
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1296

private noncomputable def pk5184 : Packet EdenMoment.prices 5184 Bundle0648.v0 :=
  witness% EdenMoment.prices 5184 Zone648.valid0 Bundle0648.v0
private theorem check5184 : test 5184 Bundle0648.v0 (EdenMoment.prices 5184) pk5184.result = true := by decide +kernel
theorem ok5184 : Done EdenMoment.prices 5184 := ⟨Bundle0648.v0,pk5184,check5184⟩

private noncomputable def pk5185 : Packet EdenMoment.prices 5185 Bundle0648.v1 :=
  witness% EdenMoment.prices 5185 Zone648.valid1 Bundle0648.v1
private theorem check5185 : test 5185 Bundle0648.v1 (EdenMoment.prices 5185) pk5185.result = true := by decide +kernel
theorem ok5185 : Done EdenMoment.prices 5185 := ⟨Bundle0648.v1,pk5185,check5185⟩

private noncomputable def pk5186 : Packet EdenMoment.prices 5186 Bundle0648.v2 :=
  witness% EdenMoment.prices 5186 Zone648.valid2 Bundle0648.v2
private theorem check5186 : test 5186 Bundle0648.v2 (EdenMoment.prices 5186) pk5186.result = true := by decide +kernel
theorem ok5186 : Done EdenMoment.prices 5186 := ⟨Bundle0648.v2,pk5186,check5186⟩

private noncomputable def pk5187 : Packet EdenMoment.prices 5187 Bundle0648.v3 :=
  witness% EdenMoment.prices 5187 Zone648.valid3 Bundle0648.v3
private theorem check5187 : test 5187 Bundle0648.v3 (EdenMoment.prices 5187) pk5187.result = true := by decide +kernel
theorem ok5187 : Done EdenMoment.prices 5187 := ⟨Bundle0648.v3,pk5187,check5187⟩
theorem ready : Complete prices 5184 5188 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5184) (EdenMoment.single ok5185)) (EdenMoment.merge (EdenMoment.single ok5186) (EdenMoment.single ok5187)))
end TiltSeg1296
#print axioms TiltSeg1296.ready
