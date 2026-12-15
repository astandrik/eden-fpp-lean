import TiltDB
import TiltImport
import Zone0664
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1329

private noncomputable def pk5316 : Packet EdenMoment.prices 5316 Bundle0664.v4 :=
  witness% EdenMoment.prices 5316 Zone664.valid4 Bundle0664.v4
private theorem check5316 : test 5316 Bundle0664.v4 (EdenMoment.prices 5316) pk5316.result = true := by decide +kernel
theorem ok5316 : Done EdenMoment.prices 5316 := ⟨Bundle0664.v4,pk5316,check5316⟩

private noncomputable def pk5317 : Packet EdenMoment.prices 5317 Bundle0664.v5 :=
  witness% EdenMoment.prices 5317 Zone664.valid5 Bundle0664.v5
private theorem check5317 : test 5317 Bundle0664.v5 (EdenMoment.prices 5317) pk5317.result = true := by decide +kernel
theorem ok5317 : Done EdenMoment.prices 5317 := ⟨Bundle0664.v5,pk5317,check5317⟩

private noncomputable def pk5318 : Packet EdenMoment.prices 5318 Bundle0664.v6 :=
  witness% EdenMoment.prices 5318 Zone664.valid6 Bundle0664.v6
private theorem check5318 : test 5318 Bundle0664.v6 (EdenMoment.prices 5318) pk5318.result = true := by decide +kernel
theorem ok5318 : Done EdenMoment.prices 5318 := ⟨Bundle0664.v6,pk5318,check5318⟩

private noncomputable def pk5319 : Packet EdenMoment.prices 5319 Bundle0664.v7 :=
  witness% EdenMoment.prices 5319 Zone664.valid7 Bundle0664.v7
private theorem check5319 : test 5319 Bundle0664.v7 (EdenMoment.prices 5319) pk5319.result = true := by decide +kernel
theorem ok5319 : Done EdenMoment.prices 5319 := ⟨Bundle0664.v7,pk5319,check5319⟩
theorem ready : Complete prices 5316 5320 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5316) (EdenMoment.single ok5317)) (EdenMoment.merge (EdenMoment.single ok5318) (EdenMoment.single ok5319)))
end TiltSeg1329
#print axioms TiltSeg1329.ready
