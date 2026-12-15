import TiltDB
import TiltImport
import Zone0262
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0524

private noncomputable def pk2096 : Packet EdenMoment.prices 2096 Bundle0262.v0 :=
  witness% EdenMoment.prices 2096 Zone262.valid0 Bundle0262.v0
private theorem check2096 : test 2096 Bundle0262.v0 (EdenMoment.prices 2096) pk2096.result = true := by decide +kernel
theorem ok2096 : Done EdenMoment.prices 2096 := ⟨Bundle0262.v0,pk2096,check2096⟩

private noncomputable def pk2097 : Packet EdenMoment.prices 2097 Bundle0262.v1 :=
  witness% EdenMoment.prices 2097 Zone262.valid1 Bundle0262.v1
private theorem check2097 : test 2097 Bundle0262.v1 (EdenMoment.prices 2097) pk2097.result = true := by decide +kernel
theorem ok2097 : Done EdenMoment.prices 2097 := ⟨Bundle0262.v1,pk2097,check2097⟩

private noncomputable def pk2098 : Packet EdenMoment.prices 2098 Bundle0262.v2 :=
  witness% EdenMoment.prices 2098 Zone262.valid2 Bundle0262.v2
private theorem check2098 : test 2098 Bundle0262.v2 (EdenMoment.prices 2098) pk2098.result = true := by decide +kernel
theorem ok2098 : Done EdenMoment.prices 2098 := ⟨Bundle0262.v2,pk2098,check2098⟩

private noncomputable def pk2099 : Packet EdenMoment.prices 2099 Bundle0262.v3 :=
  witness% EdenMoment.prices 2099 Zone262.valid3 Bundle0262.v3
private theorem check2099 : test 2099 Bundle0262.v3 (EdenMoment.prices 2099) pk2099.result = true := by decide +kernel
theorem ok2099 : Done EdenMoment.prices 2099 := ⟨Bundle0262.v3,pk2099,check2099⟩
theorem ready : Complete prices 2096 2100 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2096) (EdenMoment.single ok2097)) (EdenMoment.merge (EdenMoment.single ok2098) (EdenMoment.single ok2099)))
end TiltSeg0524
#print axioms TiltSeg0524.ready
