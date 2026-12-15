import TiltDB
import TiltImport
import Zone0043
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0087

private noncomputable def pk348 : Packet EdenMoment.prices 348 Bundle0043.v4 :=
  witness% EdenMoment.prices 348 Zone43.valid4 Bundle0043.v4
private theorem check348 : test 348 Bundle0043.v4 (EdenMoment.prices 348) pk348.result = true := by decide +kernel
theorem ok348 : Done EdenMoment.prices 348 := ⟨Bundle0043.v4,pk348,check348⟩

private noncomputable def pk349 : Packet EdenMoment.prices 349 Bundle0043.v5 :=
  witness% EdenMoment.prices 349 Zone43.valid5 Bundle0043.v5
private theorem check349 : test 349 Bundle0043.v5 (EdenMoment.prices 349) pk349.result = true := by decide +kernel
theorem ok349 : Done EdenMoment.prices 349 := ⟨Bundle0043.v5,pk349,check349⟩

private noncomputable def pk350 : Packet EdenMoment.prices 350 Bundle0043.v6 :=
  witness% EdenMoment.prices 350 Zone43.valid6 Bundle0043.v6
private theorem check350 : test 350 Bundle0043.v6 (EdenMoment.prices 350) pk350.result = true := by decide +kernel
theorem ok350 : Done EdenMoment.prices 350 := ⟨Bundle0043.v6,pk350,check350⟩

private noncomputable def pk351 : Packet EdenMoment.prices 351 Bundle0043.v7 :=
  witness% EdenMoment.prices 351 Zone43.valid7 Bundle0043.v7
private theorem check351 : test 351 Bundle0043.v7 (EdenMoment.prices 351) pk351.result = true := by decide +kernel
theorem ok351 : Done EdenMoment.prices 351 := ⟨Bundle0043.v7,pk351,check351⟩
theorem ready : Complete prices 348 352 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok348) (EdenMoment.single ok349)) (EdenMoment.merge (EdenMoment.single ok350) (EdenMoment.single ok351)))
end TiltSeg0087
#print axioms TiltSeg0087.ready
