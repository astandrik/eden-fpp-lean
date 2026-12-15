import TiltDB
import TiltImport
import Zone0512
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1024

private noncomputable def pk4096 : Packet EdenMoment.prices 4096 Bundle0512.v0 :=
  witness% EdenMoment.prices 4096 Zone512.valid0 Bundle0512.v0
private theorem check4096 : test 4096 Bundle0512.v0 (EdenMoment.prices 4096) pk4096.result = true := by decide +kernel
theorem ok4096 : Done EdenMoment.prices 4096 := ⟨Bundle0512.v0,pk4096,check4096⟩

private noncomputable def pk4097 : Packet EdenMoment.prices 4097 Bundle0512.v1 :=
  witness% EdenMoment.prices 4097 Zone512.valid1 Bundle0512.v1
private theorem check4097 : test 4097 Bundle0512.v1 (EdenMoment.prices 4097) pk4097.result = true := by decide +kernel
theorem ok4097 : Done EdenMoment.prices 4097 := ⟨Bundle0512.v1,pk4097,check4097⟩

private noncomputable def pk4098 : Packet EdenMoment.prices 4098 Bundle0512.v2 :=
  witness% EdenMoment.prices 4098 Zone512.valid2 Bundle0512.v2
private theorem check4098 : test 4098 Bundle0512.v2 (EdenMoment.prices 4098) pk4098.result = true := by decide +kernel
theorem ok4098 : Done EdenMoment.prices 4098 := ⟨Bundle0512.v2,pk4098,check4098⟩

private noncomputable def pk4099 : Packet EdenMoment.prices 4099 Bundle0512.v3 :=
  witness% EdenMoment.prices 4099 Zone512.valid3 Bundle0512.v3
private theorem check4099 : test 4099 Bundle0512.v3 (EdenMoment.prices 4099) pk4099.result = true := by decide +kernel
theorem ok4099 : Done EdenMoment.prices 4099 := ⟨Bundle0512.v3,pk4099,check4099⟩
theorem ready : Complete prices 4096 4100 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4096) (EdenMoment.single ok4097)) (EdenMoment.merge (EdenMoment.single ok4098) (EdenMoment.single ok4099)))
end TiltSeg1024
#print axioms TiltSeg1024.ready
