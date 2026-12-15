import TiltDB
import TiltImport
import Zone0564
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1128

private noncomputable def pk4512 : Packet EdenMoment.prices 4512 Bundle0564.v0 :=
  witness% EdenMoment.prices 4512 Zone564.valid0 Bundle0564.v0
private theorem check4512 : test 4512 Bundle0564.v0 (EdenMoment.prices 4512) pk4512.result = true := by decide +kernel
theorem ok4512 : Done EdenMoment.prices 4512 := ⟨Bundle0564.v0,pk4512,check4512⟩

private noncomputable def pk4513 : Packet EdenMoment.prices 4513 Bundle0564.v1 :=
  witness% EdenMoment.prices 4513 Zone564.valid1 Bundle0564.v1
private theorem check4513 : test 4513 Bundle0564.v1 (EdenMoment.prices 4513) pk4513.result = true := by decide +kernel
theorem ok4513 : Done EdenMoment.prices 4513 := ⟨Bundle0564.v1,pk4513,check4513⟩

private noncomputable def pk4514 : Packet EdenMoment.prices 4514 Bundle0564.v2 :=
  witness% EdenMoment.prices 4514 Zone564.valid2 Bundle0564.v2
private theorem check4514 : test 4514 Bundle0564.v2 (EdenMoment.prices 4514) pk4514.result = true := by decide +kernel
theorem ok4514 : Done EdenMoment.prices 4514 := ⟨Bundle0564.v2,pk4514,check4514⟩

private noncomputable def pk4515 : Packet EdenMoment.prices 4515 Bundle0564.v3 :=
  witness% EdenMoment.prices 4515 Zone564.valid3 Bundle0564.v3
private theorem check4515 : test 4515 Bundle0564.v3 (EdenMoment.prices 4515) pk4515.result = true := by decide +kernel
theorem ok4515 : Done EdenMoment.prices 4515 := ⟨Bundle0564.v3,pk4515,check4515⟩
theorem ready : Complete prices 4512 4516 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4512) (EdenMoment.single ok4513)) (EdenMoment.merge (EdenMoment.single ok4514) (EdenMoment.single ok4515)))
end TiltSeg1128
#print axioms TiltSeg1128.ready
