import TiltDB
import TiltImport
import Zone0539
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1079

private noncomputable def pk4316 : Packet EdenMoment.prices 4316 Bundle0539.v4 :=
  witness% EdenMoment.prices 4316 Zone539.valid4 Bundle0539.v4
private theorem check4316 : test 4316 Bundle0539.v4 (EdenMoment.prices 4316) pk4316.result = true := by decide +kernel
theorem ok4316 : Done EdenMoment.prices 4316 := ⟨Bundle0539.v4,pk4316,check4316⟩

private noncomputable def pk4317 : Packet EdenMoment.prices 4317 Bundle0539.v5 :=
  witness% EdenMoment.prices 4317 Zone539.valid5 Bundle0539.v5
private theorem check4317 : test 4317 Bundle0539.v5 (EdenMoment.prices 4317) pk4317.result = true := by decide +kernel
theorem ok4317 : Done EdenMoment.prices 4317 := ⟨Bundle0539.v5,pk4317,check4317⟩

private noncomputable def pk4318 : Packet EdenMoment.prices 4318 Bundle0539.v6 :=
  witness% EdenMoment.prices 4318 Zone539.valid6 Bundle0539.v6
private theorem check4318 : test 4318 Bundle0539.v6 (EdenMoment.prices 4318) pk4318.result = true := by decide +kernel
theorem ok4318 : Done EdenMoment.prices 4318 := ⟨Bundle0539.v6,pk4318,check4318⟩

private noncomputable def pk4319 : Packet EdenMoment.prices 4319 Bundle0539.v7 :=
  witness% EdenMoment.prices 4319 Zone539.valid7 Bundle0539.v7
private theorem check4319 : test 4319 Bundle0539.v7 (EdenMoment.prices 4319) pk4319.result = true := by decide +kernel
theorem ok4319 : Done EdenMoment.prices 4319 := ⟨Bundle0539.v7,pk4319,check4319⟩
theorem ready : Complete prices 4316 4320 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4316) (EdenMoment.single ok4317)) (EdenMoment.merge (EdenMoment.single ok4318) (EdenMoment.single ok4319)))
end TiltSeg1079
#print axioms TiltSeg1079.ready
