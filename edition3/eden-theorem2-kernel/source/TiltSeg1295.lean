import TiltDB
import TiltImport
import Zone0647
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1295

private noncomputable def pk5180 : Packet EdenMoment.prices 5180 Bundle0647.v4 :=
  witness% EdenMoment.prices 5180 Zone647.valid4 Bundle0647.v4
private theorem check5180 : test 5180 Bundle0647.v4 (EdenMoment.prices 5180) pk5180.result = true := by decide +kernel
theorem ok5180 : Done EdenMoment.prices 5180 := ⟨Bundle0647.v4,pk5180,check5180⟩

private noncomputable def pk5181 : Packet EdenMoment.prices 5181 Bundle0647.v5 :=
  witness% EdenMoment.prices 5181 Zone647.valid5 Bundle0647.v5
private theorem check5181 : test 5181 Bundle0647.v5 (EdenMoment.prices 5181) pk5181.result = true := by decide +kernel
theorem ok5181 : Done EdenMoment.prices 5181 := ⟨Bundle0647.v5,pk5181,check5181⟩

private noncomputable def pk5182 : Packet EdenMoment.prices 5182 Bundle0647.v6 :=
  witness% EdenMoment.prices 5182 Zone647.valid6 Bundle0647.v6
private theorem check5182 : test 5182 Bundle0647.v6 (EdenMoment.prices 5182) pk5182.result = true := by decide +kernel
theorem ok5182 : Done EdenMoment.prices 5182 := ⟨Bundle0647.v6,pk5182,check5182⟩

private noncomputable def pk5183 : Packet EdenMoment.prices 5183 Bundle0647.v7 :=
  witness% EdenMoment.prices 5183 Zone647.valid7 Bundle0647.v7
private theorem check5183 : test 5183 Bundle0647.v7 (EdenMoment.prices 5183) pk5183.result = true := by decide +kernel
theorem ok5183 : Done EdenMoment.prices 5183 := ⟨Bundle0647.v7,pk5183,check5183⟩
theorem ready : Complete prices 5180 5184 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5180) (EdenMoment.single ok5181)) (EdenMoment.merge (EdenMoment.single ok5182) (EdenMoment.single ok5183)))
end TiltSeg1295
#print axioms TiltSeg1295.ready
