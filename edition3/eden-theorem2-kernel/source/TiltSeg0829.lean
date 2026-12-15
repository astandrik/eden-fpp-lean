import TiltDB
import TiltImport
import Zone0414
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0829

private noncomputable def pk3316 : Packet EdenMoment.prices 3316 Bundle0414.v4 :=
  witness% EdenMoment.prices 3316 Zone414.valid4 Bundle0414.v4
private theorem check3316 : test 3316 Bundle0414.v4 (EdenMoment.prices 3316) pk3316.result = true := by decide +kernel
theorem ok3316 : Done EdenMoment.prices 3316 := ⟨Bundle0414.v4,pk3316,check3316⟩

private noncomputable def pk3317 : Packet EdenMoment.prices 3317 Bundle0414.v5 :=
  witness% EdenMoment.prices 3317 Zone414.valid5 Bundle0414.v5
private theorem check3317 : test 3317 Bundle0414.v5 (EdenMoment.prices 3317) pk3317.result = true := by decide +kernel
theorem ok3317 : Done EdenMoment.prices 3317 := ⟨Bundle0414.v5,pk3317,check3317⟩

private noncomputable def pk3318 : Packet EdenMoment.prices 3318 Bundle0414.v6 :=
  witness% EdenMoment.prices 3318 Zone414.valid6 Bundle0414.v6
private theorem check3318 : test 3318 Bundle0414.v6 (EdenMoment.prices 3318) pk3318.result = true := by decide +kernel
theorem ok3318 : Done EdenMoment.prices 3318 := ⟨Bundle0414.v6,pk3318,check3318⟩

private noncomputable def pk3319 : Packet EdenMoment.prices 3319 Bundle0414.v7 :=
  witness% EdenMoment.prices 3319 Zone414.valid7 Bundle0414.v7
private theorem check3319 : test 3319 Bundle0414.v7 (EdenMoment.prices 3319) pk3319.result = true := by decide +kernel
theorem ok3319 : Done EdenMoment.prices 3319 := ⟨Bundle0414.v7,pk3319,check3319⟩
theorem ready : Complete prices 3316 3320 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3316) (EdenMoment.single ok3317)) (EdenMoment.merge (EdenMoment.single ok3318) (EdenMoment.single ok3319)))
end TiltSeg0829
#print axioms TiltSeg0829.ready
