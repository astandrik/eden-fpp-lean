import TiltDB
import TiltImport
import Zone0279
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0558

private noncomputable def pk2232 : Packet EdenMoment.prices 2232 Bundle0279.v0 :=
  witness% EdenMoment.prices 2232 Zone279.valid0 Bundle0279.v0
private theorem check2232 : test 2232 Bundle0279.v0 (EdenMoment.prices 2232) pk2232.result = true := by decide +kernel
theorem ok2232 : Done EdenMoment.prices 2232 := ⟨Bundle0279.v0,pk2232,check2232⟩

private noncomputable def pk2233 : Packet EdenMoment.prices 2233 Bundle0279.v1 :=
  witness% EdenMoment.prices 2233 Zone279.valid1 Bundle0279.v1
private theorem check2233 : test 2233 Bundle0279.v1 (EdenMoment.prices 2233) pk2233.result = true := by decide +kernel
theorem ok2233 : Done EdenMoment.prices 2233 := ⟨Bundle0279.v1,pk2233,check2233⟩

private noncomputable def pk2234 : Packet EdenMoment.prices 2234 Bundle0279.v2 :=
  witness% EdenMoment.prices 2234 Zone279.valid2 Bundle0279.v2
private theorem check2234 : test 2234 Bundle0279.v2 (EdenMoment.prices 2234) pk2234.result = true := by decide +kernel
theorem ok2234 : Done EdenMoment.prices 2234 := ⟨Bundle0279.v2,pk2234,check2234⟩

private noncomputable def pk2235 : Packet EdenMoment.prices 2235 Bundle0279.v3 :=
  witness% EdenMoment.prices 2235 Zone279.valid3 Bundle0279.v3
private theorem check2235 : test 2235 Bundle0279.v3 (EdenMoment.prices 2235) pk2235.result = true := by decide +kernel
theorem ok2235 : Done EdenMoment.prices 2235 := ⟨Bundle0279.v3,pk2235,check2235⟩
theorem ready : Complete prices 2232 2236 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2232) (EdenMoment.single ok2233)) (EdenMoment.merge (EdenMoment.single ok2234) (EdenMoment.single ok2235)))
end TiltSeg0558
#print axioms TiltSeg0558.ready
