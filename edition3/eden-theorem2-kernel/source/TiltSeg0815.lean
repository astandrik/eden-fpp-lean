import TiltDB
import TiltImport
import Zone0407
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0815

private noncomputable def pk3260 : Packet EdenMoment.prices 3260 Bundle0407.v4 :=
  witness% EdenMoment.prices 3260 Zone407.valid4 Bundle0407.v4
private theorem check3260 : test 3260 Bundle0407.v4 (EdenMoment.prices 3260) pk3260.result = true := by decide +kernel
theorem ok3260 : Done EdenMoment.prices 3260 := ⟨Bundle0407.v4,pk3260,check3260⟩

private noncomputable def pk3261 : Packet EdenMoment.prices 3261 Bundle0407.v5 :=
  witness% EdenMoment.prices 3261 Zone407.valid5 Bundle0407.v5
private theorem check3261 : test 3261 Bundle0407.v5 (EdenMoment.prices 3261) pk3261.result = true := by decide +kernel
theorem ok3261 : Done EdenMoment.prices 3261 := ⟨Bundle0407.v5,pk3261,check3261⟩

private noncomputable def pk3262 : Packet EdenMoment.prices 3262 Bundle0407.v6 :=
  witness% EdenMoment.prices 3262 Zone407.valid6 Bundle0407.v6
private theorem check3262 : test 3262 Bundle0407.v6 (EdenMoment.prices 3262) pk3262.result = true := by decide +kernel
theorem ok3262 : Done EdenMoment.prices 3262 := ⟨Bundle0407.v6,pk3262,check3262⟩

private noncomputable def pk3263 : Packet EdenMoment.prices 3263 Bundle0407.v7 :=
  witness% EdenMoment.prices 3263 Zone407.valid7 Bundle0407.v7
private theorem check3263 : test 3263 Bundle0407.v7 (EdenMoment.prices 3263) pk3263.result = true := by decide +kernel
theorem ok3263 : Done EdenMoment.prices 3263 := ⟨Bundle0407.v7,pk3263,check3263⟩
theorem ready : Complete prices 3260 3264 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3260) (EdenMoment.single ok3261)) (EdenMoment.merge (EdenMoment.single ok3262) (EdenMoment.single ok3263)))
end TiltSeg0815
#print axioms TiltSeg0815.ready
