import TiltDB
import TiltImport
import Zone0072
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0144

private noncomputable def pk576 : Packet EdenMoment.prices 576 Bundle0072.v0 :=
  witness% EdenMoment.prices 576 Zone72.valid0 Bundle0072.v0
private theorem check576 : test 576 Bundle0072.v0 (EdenMoment.prices 576) pk576.result = true := by decide +kernel
theorem ok576 : Done EdenMoment.prices 576 := ⟨Bundle0072.v0,pk576,check576⟩

private noncomputable def pk577 : Packet EdenMoment.prices 577 Bundle0072.v1 :=
  witness% EdenMoment.prices 577 Zone72.valid1 Bundle0072.v1
private theorem check577 : test 577 Bundle0072.v1 (EdenMoment.prices 577) pk577.result = true := by decide +kernel
theorem ok577 : Done EdenMoment.prices 577 := ⟨Bundle0072.v1,pk577,check577⟩

private noncomputable def pk578 : Packet EdenMoment.prices 578 Bundle0072.v2 :=
  witness% EdenMoment.prices 578 Zone72.valid2 Bundle0072.v2
private theorem check578 : test 578 Bundle0072.v2 (EdenMoment.prices 578) pk578.result = true := by decide +kernel
theorem ok578 : Done EdenMoment.prices 578 := ⟨Bundle0072.v2,pk578,check578⟩

private noncomputable def pk579 : Packet EdenMoment.prices 579 Bundle0072.v3 :=
  witness% EdenMoment.prices 579 Zone72.valid3 Bundle0072.v3
private theorem check579 : test 579 Bundle0072.v3 (EdenMoment.prices 579) pk579.result = true := by decide +kernel
theorem ok579 : Done EdenMoment.prices 579 := ⟨Bundle0072.v3,pk579,check579⟩
theorem ready : Complete prices 576 580 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok576) (EdenMoment.single ok577)) (EdenMoment.merge (EdenMoment.single ok578) (EdenMoment.single ok579)))
end TiltSeg0144
#print axioms TiltSeg0144.ready
