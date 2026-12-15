import TiltDB
import TiltImport
import Zone0529
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1058

private noncomputable def pk4232 : Packet EdenMoment.prices 4232 Bundle0529.v0 :=
  witness% EdenMoment.prices 4232 Zone529.valid0 Bundle0529.v0
private theorem check4232 : test 4232 Bundle0529.v0 (EdenMoment.prices 4232) pk4232.result = true := by decide +kernel
theorem ok4232 : Done EdenMoment.prices 4232 := ⟨Bundle0529.v0,pk4232,check4232⟩

private noncomputable def pk4233 : Packet EdenMoment.prices 4233 Bundle0529.v1 :=
  witness% EdenMoment.prices 4233 Zone529.valid1 Bundle0529.v1
private theorem check4233 : test 4233 Bundle0529.v1 (EdenMoment.prices 4233) pk4233.result = true := by decide +kernel
theorem ok4233 : Done EdenMoment.prices 4233 := ⟨Bundle0529.v1,pk4233,check4233⟩

private noncomputable def pk4234 : Packet EdenMoment.prices 4234 Bundle0529.v2 :=
  witness% EdenMoment.prices 4234 Zone529.valid2 Bundle0529.v2
private theorem check4234 : test 4234 Bundle0529.v2 (EdenMoment.prices 4234) pk4234.result = true := by decide +kernel
theorem ok4234 : Done EdenMoment.prices 4234 := ⟨Bundle0529.v2,pk4234,check4234⟩

private noncomputable def pk4235 : Packet EdenMoment.prices 4235 Bundle0529.v3 :=
  witness% EdenMoment.prices 4235 Zone529.valid3 Bundle0529.v3
private theorem check4235 : test 4235 Bundle0529.v3 (EdenMoment.prices 4235) pk4235.result = true := by decide +kernel
theorem ok4235 : Done EdenMoment.prices 4235 := ⟨Bundle0529.v3,pk4235,check4235⟩
theorem ready : Complete prices 4232 4236 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4232) (EdenMoment.single ok4233)) (EdenMoment.merge (EdenMoment.single ok4234) (EdenMoment.single ok4235)))
end TiltSeg1058
#print axioms TiltSeg1058.ready
