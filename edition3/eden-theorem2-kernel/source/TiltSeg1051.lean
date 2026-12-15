import TiltDB
import TiltImport
import Zone0525
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1051

private noncomputable def pk4204 : Packet EdenMoment.prices 4204 Bundle0525.v4 :=
  witness% EdenMoment.prices 4204 Zone525.valid4 Bundle0525.v4
private theorem check4204 : test 4204 Bundle0525.v4 (EdenMoment.prices 4204) pk4204.result = true := by decide +kernel
theorem ok4204 : Done EdenMoment.prices 4204 := ⟨Bundle0525.v4,pk4204,check4204⟩

private noncomputable def pk4205 : Packet EdenMoment.prices 4205 Bundle0525.v5 :=
  witness% EdenMoment.prices 4205 Zone525.valid5 Bundle0525.v5
private theorem check4205 : test 4205 Bundle0525.v5 (EdenMoment.prices 4205) pk4205.result = true := by decide +kernel
theorem ok4205 : Done EdenMoment.prices 4205 := ⟨Bundle0525.v5,pk4205,check4205⟩

private noncomputable def pk4206 : Packet EdenMoment.prices 4206 Bundle0525.v6 :=
  witness% EdenMoment.prices 4206 Zone525.valid6 Bundle0525.v6
private theorem check4206 : test 4206 Bundle0525.v6 (EdenMoment.prices 4206) pk4206.result = true := by decide +kernel
theorem ok4206 : Done EdenMoment.prices 4206 := ⟨Bundle0525.v6,pk4206,check4206⟩

private noncomputable def pk4207 : Packet EdenMoment.prices 4207 Bundle0525.v7 :=
  witness% EdenMoment.prices 4207 Zone525.valid7 Bundle0525.v7
private theorem check4207 : test 4207 Bundle0525.v7 (EdenMoment.prices 4207) pk4207.result = true := by decide +kernel
theorem ok4207 : Done EdenMoment.prices 4207 := ⟨Bundle0525.v7,pk4207,check4207⟩
theorem ready : Complete prices 4204 4208 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4204) (EdenMoment.single ok4205)) (EdenMoment.merge (EdenMoment.single ok4206) (EdenMoment.single ok4207)))
end TiltSeg1051
#print axioms TiltSeg1051.ready
