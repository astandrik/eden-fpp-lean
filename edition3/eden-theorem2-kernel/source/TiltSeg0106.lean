import TiltDB
import TiltImport
import Zone0053
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0106

private noncomputable def pk424 : Packet EdenMoment.prices 424 Bundle0053.v0 :=
  witness% EdenMoment.prices 424 Zone53.valid0 Bundle0053.v0
private theorem check424 : test 424 Bundle0053.v0 (EdenMoment.prices 424) pk424.result = true := by decide +kernel
theorem ok424 : Done EdenMoment.prices 424 := ⟨Bundle0053.v0,pk424,check424⟩

private noncomputable def pk425 : Packet EdenMoment.prices 425 Bundle0053.v1 :=
  witness% EdenMoment.prices 425 Zone53.valid1 Bundle0053.v1
private theorem check425 : test 425 Bundle0053.v1 (EdenMoment.prices 425) pk425.result = true := by decide +kernel
theorem ok425 : Done EdenMoment.prices 425 := ⟨Bundle0053.v1,pk425,check425⟩

private noncomputable def pk426 : Packet EdenMoment.prices 426 Bundle0053.v2 :=
  witness% EdenMoment.prices 426 Zone53.valid2 Bundle0053.v2
private theorem check426 : test 426 Bundle0053.v2 (EdenMoment.prices 426) pk426.result = true := by decide +kernel
theorem ok426 : Done EdenMoment.prices 426 := ⟨Bundle0053.v2,pk426,check426⟩

private noncomputable def pk427 : Packet EdenMoment.prices 427 Bundle0053.v3 :=
  witness% EdenMoment.prices 427 Zone53.valid3 Bundle0053.v3
private theorem check427 : test 427 Bundle0053.v3 (EdenMoment.prices 427) pk427.result = true := by decide +kernel
theorem ok427 : Done EdenMoment.prices 427 := ⟨Bundle0053.v3,pk427,check427⟩
theorem ready : Complete prices 424 428 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok424) (EdenMoment.single ok425)) (EdenMoment.merge (EdenMoment.single ok426) (EdenMoment.single ok427)))
end TiltSeg0106
#print axioms TiltSeg0106.ready
