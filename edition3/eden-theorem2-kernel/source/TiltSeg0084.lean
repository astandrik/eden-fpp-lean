import TiltDB
import TiltImport
import Zone0042
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0084

private noncomputable def pk336 : Packet EdenMoment.prices 336 Bundle0042.v0 :=
  witness% EdenMoment.prices 336 Zone42.valid0 Bundle0042.v0
private theorem check336 : test 336 Bundle0042.v0 (EdenMoment.prices 336) pk336.result = true := by decide +kernel
theorem ok336 : Done EdenMoment.prices 336 := ⟨Bundle0042.v0,pk336,check336⟩

private noncomputable def pk337 : Packet EdenMoment.prices 337 Bundle0042.v1 :=
  witness% EdenMoment.prices 337 Zone42.valid1 Bundle0042.v1
private theorem check337 : test 337 Bundle0042.v1 (EdenMoment.prices 337) pk337.result = true := by decide +kernel
theorem ok337 : Done EdenMoment.prices 337 := ⟨Bundle0042.v1,pk337,check337⟩

private noncomputable def pk338 : Packet EdenMoment.prices 338 Bundle0042.v2 :=
  witness% EdenMoment.prices 338 Zone42.valid2 Bundle0042.v2
private theorem check338 : test 338 Bundle0042.v2 (EdenMoment.prices 338) pk338.result = true := by decide +kernel
theorem ok338 : Done EdenMoment.prices 338 := ⟨Bundle0042.v2,pk338,check338⟩

private noncomputable def pk339 : Packet EdenMoment.prices 339 Bundle0042.v3 :=
  witness% EdenMoment.prices 339 Zone42.valid3 Bundle0042.v3
private theorem check339 : test 339 Bundle0042.v3 (EdenMoment.prices 339) pk339.result = true := by decide +kernel
theorem ok339 : Done EdenMoment.prices 339 := ⟨Bundle0042.v3,pk339,check339⟩
theorem ready : Complete prices 336 340 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok336) (EdenMoment.single ok337)) (EdenMoment.merge (EdenMoment.single ok338) (EdenMoment.single ok339)))
end TiltSeg0084
#print axioms TiltSeg0084.ready
