import TiltDB
import TiltImport
import Zone0511
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1022

private noncomputable def pk4088 : Packet EdenMoment.prices 4088 Bundle0511.v0 :=
  witness% EdenMoment.prices 4088 Zone511.valid0 Bundle0511.v0
private theorem check4088 : test 4088 Bundle0511.v0 (EdenMoment.prices 4088) pk4088.result = true := by decide +kernel
theorem ok4088 : Done EdenMoment.prices 4088 := ⟨Bundle0511.v0,pk4088,check4088⟩

private noncomputable def pk4089 : Packet EdenMoment.prices 4089 Bundle0511.v1 :=
  witness% EdenMoment.prices 4089 Zone511.valid1 Bundle0511.v1
private theorem check4089 : test 4089 Bundle0511.v1 (EdenMoment.prices 4089) pk4089.result = true := by decide +kernel
theorem ok4089 : Done EdenMoment.prices 4089 := ⟨Bundle0511.v1,pk4089,check4089⟩

private noncomputable def pk4090 : Packet EdenMoment.prices 4090 Bundle0511.v2 :=
  witness% EdenMoment.prices 4090 Zone511.valid2 Bundle0511.v2
private theorem check4090 : test 4090 Bundle0511.v2 (EdenMoment.prices 4090) pk4090.result = true := by decide +kernel
theorem ok4090 : Done EdenMoment.prices 4090 := ⟨Bundle0511.v2,pk4090,check4090⟩

private noncomputable def pk4091 : Packet EdenMoment.prices 4091 Bundle0511.v3 :=
  witness% EdenMoment.prices 4091 Zone511.valid3 Bundle0511.v3
private theorem check4091 : test 4091 Bundle0511.v3 (EdenMoment.prices 4091) pk4091.result = true := by decide +kernel
theorem ok4091 : Done EdenMoment.prices 4091 := ⟨Bundle0511.v3,pk4091,check4091⟩
theorem ready : Complete prices 4088 4092 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4088) (EdenMoment.single ok4089)) (EdenMoment.merge (EdenMoment.single ok4090) (EdenMoment.single ok4091)))
end TiltSeg1022
#print axioms TiltSeg1022.ready
