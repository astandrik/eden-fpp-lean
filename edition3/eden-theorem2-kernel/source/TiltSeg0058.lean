import TiltDB
import TiltImport
import Zone0029
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0058

private noncomputable def pk232 : Packet EdenMoment.prices 232 Bundle0029.v0 :=
  witness% EdenMoment.prices 232 Zone29.valid0 Bundle0029.v0
private theorem check232 : test 232 Bundle0029.v0 (EdenMoment.prices 232) pk232.result = true := by decide +kernel
theorem ok232 : Done EdenMoment.prices 232 := ⟨Bundle0029.v0,pk232,check232⟩

private noncomputable def pk233 : Packet EdenMoment.prices 233 Bundle0029.v1 :=
  witness% EdenMoment.prices 233 Zone29.valid1 Bundle0029.v1
private theorem check233 : test 233 Bundle0029.v1 (EdenMoment.prices 233) pk233.result = true := by decide +kernel
theorem ok233 : Done EdenMoment.prices 233 := ⟨Bundle0029.v1,pk233,check233⟩

private noncomputable def pk234 : Packet EdenMoment.prices 234 Bundle0029.v2 :=
  witness% EdenMoment.prices 234 Zone29.valid2 Bundle0029.v2
private theorem check234 : test 234 Bundle0029.v2 (EdenMoment.prices 234) pk234.result = true := by decide +kernel
theorem ok234 : Done EdenMoment.prices 234 := ⟨Bundle0029.v2,pk234,check234⟩

private noncomputable def pk235 : Packet EdenMoment.prices 235 Bundle0029.v3 :=
  witness% EdenMoment.prices 235 Zone29.valid3 Bundle0029.v3
private theorem check235 : test 235 Bundle0029.v3 (EdenMoment.prices 235) pk235.result = true := by decide +kernel
theorem ok235 : Done EdenMoment.prices 235 := ⟨Bundle0029.v3,pk235,check235⟩
theorem ready : Complete prices 232 236 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok232) (EdenMoment.single ok233)) (EdenMoment.merge (EdenMoment.single ok234) (EdenMoment.single ok235)))
end TiltSeg0058
#print axioms TiltSeg0058.ready
