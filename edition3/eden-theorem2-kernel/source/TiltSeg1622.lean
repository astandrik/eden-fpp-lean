import TiltDB
import TiltImport
import Zone0811
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1622

private noncomputable def pk6488 : Packet EdenMoment.prices 6488 Bundle0811.v0 :=
  witness% EdenMoment.prices 6488 Zone811.valid0 Bundle0811.v0
private theorem check6488 : test 6488 Bundle0811.v0 (EdenMoment.prices 6488) pk6488.result = true := by decide +kernel
theorem ok6488 : Done EdenMoment.prices 6488 := ⟨Bundle0811.v0,pk6488,check6488⟩

private noncomputable def pk6489 : Packet EdenMoment.prices 6489 Bundle0811.v1 :=
  witness% EdenMoment.prices 6489 Zone811.valid1 Bundle0811.v1
private theorem check6489 : test 6489 Bundle0811.v1 (EdenMoment.prices 6489) pk6489.result = true := by decide +kernel
theorem ok6489 : Done EdenMoment.prices 6489 := ⟨Bundle0811.v1,pk6489,check6489⟩

private noncomputable def pk6490 : Packet EdenMoment.prices 6490 Bundle0811.v2 :=
  witness% EdenMoment.prices 6490 Zone811.valid2 Bundle0811.v2
private theorem check6490 : test 6490 Bundle0811.v2 (EdenMoment.prices 6490) pk6490.result = true := by decide +kernel
theorem ok6490 : Done EdenMoment.prices 6490 := ⟨Bundle0811.v2,pk6490,check6490⟩

private noncomputable def pk6491 : Packet EdenMoment.prices 6491 Bundle0811.v3 :=
  witness% EdenMoment.prices 6491 Zone811.valid3 Bundle0811.v3
private theorem check6491 : test 6491 Bundle0811.v3 (EdenMoment.prices 6491) pk6491.result = true := by decide +kernel
theorem ok6491 : Done EdenMoment.prices 6491 := ⟨Bundle0811.v3,pk6491,check6491⟩
theorem ready : Complete prices 6488 6492 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6488) (EdenMoment.single ok6489)) (EdenMoment.merge (EdenMoment.single ok6490) (EdenMoment.single ok6491)))
end TiltSeg1622
#print axioms TiltSeg1622.ready
