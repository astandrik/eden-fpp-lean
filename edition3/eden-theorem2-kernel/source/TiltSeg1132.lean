import TiltDB
import TiltImport
import Zone0566
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1132

private noncomputable def pk4528 : Packet EdenMoment.prices 4528 Bundle0566.v0 :=
  witness% EdenMoment.prices 4528 Zone566.valid0 Bundle0566.v0
private theorem check4528 : test 4528 Bundle0566.v0 (EdenMoment.prices 4528) pk4528.result = true := by decide +kernel
theorem ok4528 : Done EdenMoment.prices 4528 := ⟨Bundle0566.v0,pk4528,check4528⟩

private noncomputable def pk4529 : Packet EdenMoment.prices 4529 Bundle0566.v1 :=
  witness% EdenMoment.prices 4529 Zone566.valid1 Bundle0566.v1
private theorem check4529 : test 4529 Bundle0566.v1 (EdenMoment.prices 4529) pk4529.result = true := by decide +kernel
theorem ok4529 : Done EdenMoment.prices 4529 := ⟨Bundle0566.v1,pk4529,check4529⟩

private noncomputable def pk4530 : Packet EdenMoment.prices 4530 Bundle0566.v2 :=
  witness% EdenMoment.prices 4530 Zone566.valid2 Bundle0566.v2
private theorem check4530 : test 4530 Bundle0566.v2 (EdenMoment.prices 4530) pk4530.result = true := by decide +kernel
theorem ok4530 : Done EdenMoment.prices 4530 := ⟨Bundle0566.v2,pk4530,check4530⟩

private noncomputable def pk4531 : Packet EdenMoment.prices 4531 Bundle0566.v3 :=
  witness% EdenMoment.prices 4531 Zone566.valid3 Bundle0566.v3
private theorem check4531 : test 4531 Bundle0566.v3 (EdenMoment.prices 4531) pk4531.result = true := by decide +kernel
theorem ok4531 : Done EdenMoment.prices 4531 := ⟨Bundle0566.v3,pk4531,check4531⟩
theorem ready : Complete prices 4528 4532 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4528) (EdenMoment.single ok4529)) (EdenMoment.merge (EdenMoment.single ok4530) (EdenMoment.single ok4531)))
end TiltSeg1132
#print axioms TiltSeg1132.ready
