import TiltDB
import TiltImport
import Zone0060
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0120

private noncomputable def pk480 : Packet EdenMoment.prices 480 Bundle0060.v0 :=
  witness% EdenMoment.prices 480 Zone60.valid0 Bundle0060.v0
private theorem check480 : test 480 Bundle0060.v0 (EdenMoment.prices 480) pk480.result = true := by decide +kernel
theorem ok480 : Done EdenMoment.prices 480 := ⟨Bundle0060.v0,pk480,check480⟩

private noncomputable def pk481 : Packet EdenMoment.prices 481 Bundle0060.v1 :=
  witness% EdenMoment.prices 481 Zone60.valid1 Bundle0060.v1
private theorem check481 : test 481 Bundle0060.v1 (EdenMoment.prices 481) pk481.result = true := by decide +kernel
theorem ok481 : Done EdenMoment.prices 481 := ⟨Bundle0060.v1,pk481,check481⟩

private noncomputable def pk482 : Packet EdenMoment.prices 482 Bundle0060.v2 :=
  witness% EdenMoment.prices 482 Zone60.valid2 Bundle0060.v2
private theorem check482 : test 482 Bundle0060.v2 (EdenMoment.prices 482) pk482.result = true := by decide +kernel
theorem ok482 : Done EdenMoment.prices 482 := ⟨Bundle0060.v2,pk482,check482⟩

private noncomputable def pk483 : Packet EdenMoment.prices 483 Bundle0060.v3 :=
  witness% EdenMoment.prices 483 Zone60.valid3 Bundle0060.v3
private theorem check483 : test 483 Bundle0060.v3 (EdenMoment.prices 483) pk483.result = true := by decide +kernel
theorem ok483 : Done EdenMoment.prices 483 := ⟨Bundle0060.v3,pk483,check483⟩
theorem ready : Complete prices 480 484 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok480) (EdenMoment.single ok481)) (EdenMoment.merge (EdenMoment.single ok482) (EdenMoment.single ok483)))
end TiltSeg0120
#print axioms TiltSeg0120.ready
