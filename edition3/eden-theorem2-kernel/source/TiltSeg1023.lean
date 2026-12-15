import TiltDB
import TiltImport
import Zone0511
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1023

private noncomputable def pk4092 : Packet EdenMoment.prices 4092 Bundle0511.v4 :=
  witness% EdenMoment.prices 4092 Zone511.valid4 Bundle0511.v4
private theorem check4092 : test 4092 Bundle0511.v4 (EdenMoment.prices 4092) pk4092.result = true := by decide +kernel
theorem ok4092 : Done EdenMoment.prices 4092 := ⟨Bundle0511.v4,pk4092,check4092⟩

private noncomputable def pk4093 : Packet EdenMoment.prices 4093 Bundle0511.v5 :=
  witness% EdenMoment.prices 4093 Zone511.valid5 Bundle0511.v5
private theorem check4093 : test 4093 Bundle0511.v5 (EdenMoment.prices 4093) pk4093.result = true := by decide +kernel
theorem ok4093 : Done EdenMoment.prices 4093 := ⟨Bundle0511.v5,pk4093,check4093⟩

private noncomputable def pk4094 : Packet EdenMoment.prices 4094 Bundle0511.v6 :=
  witness% EdenMoment.prices 4094 Zone511.valid6 Bundle0511.v6
private theorem check4094 : test 4094 Bundle0511.v6 (EdenMoment.prices 4094) pk4094.result = true := by decide +kernel
theorem ok4094 : Done EdenMoment.prices 4094 := ⟨Bundle0511.v6,pk4094,check4094⟩

private noncomputable def pk4095 : Packet EdenMoment.prices 4095 Bundle0511.v7 :=
  witness% EdenMoment.prices 4095 Zone511.valid7 Bundle0511.v7
private theorem check4095 : test 4095 Bundle0511.v7 (EdenMoment.prices 4095) pk4095.result = true := by decide +kernel
theorem ok4095 : Done EdenMoment.prices 4095 := ⟨Bundle0511.v7,pk4095,check4095⟩
theorem ready : Complete prices 4092 4096 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4092) (EdenMoment.single ok4093)) (EdenMoment.merge (EdenMoment.single ok4094) (EdenMoment.single ok4095)))
end TiltSeg1023
#print axioms TiltSeg1023.ready
