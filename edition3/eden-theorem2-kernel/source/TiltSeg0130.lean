import TiltDB
import TiltImport
import Zone0065
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0130

private noncomputable def pk520 : Packet EdenMoment.prices 520 Bundle0065.v0 :=
  witness% EdenMoment.prices 520 Zone65.valid0 Bundle0065.v0
private theorem check520 : test 520 Bundle0065.v0 (EdenMoment.prices 520) pk520.result = true := by decide +kernel
theorem ok520 : Done EdenMoment.prices 520 := ⟨Bundle0065.v0,pk520,check520⟩

private noncomputable def pk521 : Packet EdenMoment.prices 521 Bundle0065.v1 :=
  witness% EdenMoment.prices 521 Zone65.valid1 Bundle0065.v1
private theorem check521 : test 521 Bundle0065.v1 (EdenMoment.prices 521) pk521.result = true := by decide +kernel
theorem ok521 : Done EdenMoment.prices 521 := ⟨Bundle0065.v1,pk521,check521⟩

private noncomputable def pk522 : Packet EdenMoment.prices 522 Bundle0065.v2 :=
  witness% EdenMoment.prices 522 Zone65.valid2 Bundle0065.v2
private theorem check522 : test 522 Bundle0065.v2 (EdenMoment.prices 522) pk522.result = true := by decide +kernel
theorem ok522 : Done EdenMoment.prices 522 := ⟨Bundle0065.v2,pk522,check522⟩

private noncomputable def pk523 : Packet EdenMoment.prices 523 Bundle0065.v3 :=
  witness% EdenMoment.prices 523 Zone65.valid3 Bundle0065.v3
private theorem check523 : test 523 Bundle0065.v3 (EdenMoment.prices 523) pk523.result = true := by decide +kernel
theorem ok523 : Done EdenMoment.prices 523 := ⟨Bundle0065.v3,pk523,check523⟩
theorem ready : Complete prices 520 524 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok520) (EdenMoment.single ok521)) (EdenMoment.merge (EdenMoment.single ok522) (EdenMoment.single ok523)))
end TiltSeg0130
#print axioms TiltSeg0130.ready
