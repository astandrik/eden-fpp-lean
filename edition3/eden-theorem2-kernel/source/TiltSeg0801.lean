import TiltDB
import TiltImport
import Zone0400
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0801

private noncomputable def pk3204 : Packet EdenMoment.prices 3204 Bundle0400.v4 :=
  witness% EdenMoment.prices 3204 Zone400.valid4 Bundle0400.v4
private theorem check3204 : test 3204 Bundle0400.v4 (EdenMoment.prices 3204) pk3204.result = true := by decide +kernel
theorem ok3204 : Done EdenMoment.prices 3204 := ⟨Bundle0400.v4,pk3204,check3204⟩

private noncomputable def pk3205 : Packet EdenMoment.prices 3205 Bundle0400.v5 :=
  witness% EdenMoment.prices 3205 Zone400.valid5 Bundle0400.v5
private theorem check3205 : test 3205 Bundle0400.v5 (EdenMoment.prices 3205) pk3205.result = true := by decide +kernel
theorem ok3205 : Done EdenMoment.prices 3205 := ⟨Bundle0400.v5,pk3205,check3205⟩

private noncomputable def pk3206 : Packet EdenMoment.prices 3206 Bundle0400.v6 :=
  witness% EdenMoment.prices 3206 Zone400.valid6 Bundle0400.v6
private theorem check3206 : test 3206 Bundle0400.v6 (EdenMoment.prices 3206) pk3206.result = true := by decide +kernel
theorem ok3206 : Done EdenMoment.prices 3206 := ⟨Bundle0400.v6,pk3206,check3206⟩

private noncomputable def pk3207 : Packet EdenMoment.prices 3207 Bundle0400.v7 :=
  witness% EdenMoment.prices 3207 Zone400.valid7 Bundle0400.v7
private theorem check3207 : test 3207 Bundle0400.v7 (EdenMoment.prices 3207) pk3207.result = true := by decide +kernel
theorem ok3207 : Done EdenMoment.prices 3207 := ⟨Bundle0400.v7,pk3207,check3207⟩
theorem ready : Complete prices 3204 3208 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3204) (EdenMoment.single ok3205)) (EdenMoment.merge (EdenMoment.single ok3206) (EdenMoment.single ok3207)))
end TiltSeg0801
#print axioms TiltSeg0801.ready
