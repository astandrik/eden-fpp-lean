import TiltDB
import TiltImport
import Zone0546
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1093

private noncomputable def pk4372 : Packet EdenMoment.prices 4372 Bundle0546.v4 :=
  witness% EdenMoment.prices 4372 Zone546.valid4 Bundle0546.v4
private theorem check4372 : test 4372 Bundle0546.v4 (EdenMoment.prices 4372) pk4372.result = true := by decide +kernel
theorem ok4372 : Done EdenMoment.prices 4372 := ⟨Bundle0546.v4,pk4372,check4372⟩

private noncomputable def pk4373 : Packet EdenMoment.prices 4373 Bundle0546.v5 :=
  witness% EdenMoment.prices 4373 Zone546.valid5 Bundle0546.v5
private theorem check4373 : test 4373 Bundle0546.v5 (EdenMoment.prices 4373) pk4373.result = true := by decide +kernel
theorem ok4373 : Done EdenMoment.prices 4373 := ⟨Bundle0546.v5,pk4373,check4373⟩

private noncomputable def pk4374 : Packet EdenMoment.prices 4374 Bundle0546.v6 :=
  witness% EdenMoment.prices 4374 Zone546.valid6 Bundle0546.v6
private theorem check4374 : test 4374 Bundle0546.v6 (EdenMoment.prices 4374) pk4374.result = true := by decide +kernel
theorem ok4374 : Done EdenMoment.prices 4374 := ⟨Bundle0546.v6,pk4374,check4374⟩

private noncomputable def pk4375 : Packet EdenMoment.prices 4375 Bundle0546.v7 :=
  witness% EdenMoment.prices 4375 Zone546.valid7 Bundle0546.v7
private theorem check4375 : test 4375 Bundle0546.v7 (EdenMoment.prices 4375) pk4375.result = true := by decide +kernel
theorem ok4375 : Done EdenMoment.prices 4375 := ⟨Bundle0546.v7,pk4375,check4375⟩
theorem ready : Complete prices 4372 4376 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4372) (EdenMoment.single ok4373)) (EdenMoment.merge (EdenMoment.single ok4374) (EdenMoment.single ok4375)))
end TiltSeg1093
#print axioms TiltSeg1093.ready
