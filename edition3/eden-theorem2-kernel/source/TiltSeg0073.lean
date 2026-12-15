import TiltDB
import TiltImport
import Zone0036
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0073

private noncomputable def pk292 : Packet EdenMoment.prices 292 Bundle0036.v4 :=
  witness% EdenMoment.prices 292 Zone36.valid4 Bundle0036.v4
private theorem check292 : test 292 Bundle0036.v4 (EdenMoment.prices 292) pk292.result = true := by decide +kernel
theorem ok292 : Done EdenMoment.prices 292 := ⟨Bundle0036.v4,pk292,check292⟩

private noncomputable def pk293 : Packet EdenMoment.prices 293 Bundle0036.v5 :=
  witness% EdenMoment.prices 293 Zone36.valid5 Bundle0036.v5
private theorem check293 : test 293 Bundle0036.v5 (EdenMoment.prices 293) pk293.result = true := by decide +kernel
theorem ok293 : Done EdenMoment.prices 293 := ⟨Bundle0036.v5,pk293,check293⟩

private noncomputable def pk294 : Packet EdenMoment.prices 294 Bundle0036.v6 :=
  witness% EdenMoment.prices 294 Zone36.valid6 Bundle0036.v6
private theorem check294 : test 294 Bundle0036.v6 (EdenMoment.prices 294) pk294.result = true := by decide +kernel
theorem ok294 : Done EdenMoment.prices 294 := ⟨Bundle0036.v6,pk294,check294⟩

private noncomputable def pk295 : Packet EdenMoment.prices 295 Bundle0036.v7 :=
  witness% EdenMoment.prices 295 Zone36.valid7 Bundle0036.v7
private theorem check295 : test 295 Bundle0036.v7 (EdenMoment.prices 295) pk295.result = true := by decide +kernel
theorem ok295 : Done EdenMoment.prices 295 := ⟨Bundle0036.v7,pk295,check295⟩
theorem ready : Complete prices 292 296 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok292) (EdenMoment.single ok293)) (EdenMoment.merge (EdenMoment.single ok294) (EdenMoment.single ok295)))
end TiltSeg0073
#print axioms TiltSeg0073.ready
