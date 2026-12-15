import TiltDB
import TiltImport
import Zone0617
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1234

private noncomputable def pk4936 : Packet EdenMoment.prices 4936 Bundle0617.v0 :=
  witness% EdenMoment.prices 4936 Zone617.valid0 Bundle0617.v0
private theorem check4936 : test 4936 Bundle0617.v0 (EdenMoment.prices 4936) pk4936.result = true := by decide +kernel
theorem ok4936 : Done EdenMoment.prices 4936 := ⟨Bundle0617.v0,pk4936,check4936⟩

private noncomputable def pk4937 : Packet EdenMoment.prices 4937 Bundle0617.v1 :=
  witness% EdenMoment.prices 4937 Zone617.valid1 Bundle0617.v1
private theorem check4937 : test 4937 Bundle0617.v1 (EdenMoment.prices 4937) pk4937.result = true := by decide +kernel
theorem ok4937 : Done EdenMoment.prices 4937 := ⟨Bundle0617.v1,pk4937,check4937⟩

private noncomputable def pk4938 : Packet EdenMoment.prices 4938 Bundle0617.v2 :=
  witness% EdenMoment.prices 4938 Zone617.valid2 Bundle0617.v2
private theorem check4938 : test 4938 Bundle0617.v2 (EdenMoment.prices 4938) pk4938.result = true := by decide +kernel
theorem ok4938 : Done EdenMoment.prices 4938 := ⟨Bundle0617.v2,pk4938,check4938⟩

private noncomputable def pk4939 : Packet EdenMoment.prices 4939 Bundle0617.v3 :=
  witness% EdenMoment.prices 4939 Zone617.valid3 Bundle0617.v3
private theorem check4939 : test 4939 Bundle0617.v3 (EdenMoment.prices 4939) pk4939.result = true := by decide +kernel
theorem ok4939 : Done EdenMoment.prices 4939 := ⟨Bundle0617.v3,pk4939,check4939⟩
theorem ready : Complete prices 4936 4940 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4936) (EdenMoment.single ok4937)) (EdenMoment.merge (EdenMoment.single ok4938) (EdenMoment.single ok4939)))
end TiltSeg1234
#print axioms TiltSeg1234.ready
