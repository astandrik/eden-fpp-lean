import TiltDB
import TiltImport
import Zone0547
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1094

private noncomputable def pk4376 : Packet EdenMoment.prices 4376 Bundle0547.v0 :=
  witness% EdenMoment.prices 4376 Zone547.valid0 Bundle0547.v0
private theorem check4376 : test 4376 Bundle0547.v0 (EdenMoment.prices 4376) pk4376.result = true := by decide +kernel
theorem ok4376 : Done EdenMoment.prices 4376 := ⟨Bundle0547.v0,pk4376,check4376⟩

private noncomputable def pk4377 : Packet EdenMoment.prices 4377 Bundle0547.v1 :=
  witness% EdenMoment.prices 4377 Zone547.valid1 Bundle0547.v1
private theorem check4377 : test 4377 Bundle0547.v1 (EdenMoment.prices 4377) pk4377.result = true := by decide +kernel
theorem ok4377 : Done EdenMoment.prices 4377 := ⟨Bundle0547.v1,pk4377,check4377⟩

private noncomputable def pk4378 : Packet EdenMoment.prices 4378 Bundle0547.v2 :=
  witness% EdenMoment.prices 4378 Zone547.valid2 Bundle0547.v2
private theorem check4378 : test 4378 Bundle0547.v2 (EdenMoment.prices 4378) pk4378.result = true := by decide +kernel
theorem ok4378 : Done EdenMoment.prices 4378 := ⟨Bundle0547.v2,pk4378,check4378⟩

private noncomputable def pk4379 : Packet EdenMoment.prices 4379 Bundle0547.v3 :=
  witness% EdenMoment.prices 4379 Zone547.valid3 Bundle0547.v3
private theorem check4379 : test 4379 Bundle0547.v3 (EdenMoment.prices 4379) pk4379.result = true := by decide +kernel
theorem ok4379 : Done EdenMoment.prices 4379 := ⟨Bundle0547.v3,pk4379,check4379⟩
theorem ready : Complete prices 4376 4380 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4376) (EdenMoment.single ok4377)) (EdenMoment.merge (EdenMoment.single ok4378) (EdenMoment.single ok4379)))
end TiltSeg1094
#print axioms TiltSeg1094.ready
