import TiltDB
import TiltImport
import Zone0762
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1524

private noncomputable def pk6096 : Packet EdenMoment.prices 6096 Bundle0762.v0 :=
  witness% EdenMoment.prices 6096 Zone762.valid0 Bundle0762.v0
private theorem check6096 : test 6096 Bundle0762.v0 (EdenMoment.prices 6096) pk6096.result = true := by decide +kernel
theorem ok6096 : Done EdenMoment.prices 6096 := ⟨Bundle0762.v0,pk6096,check6096⟩

private noncomputable def pk6097 : Packet EdenMoment.prices 6097 Bundle0762.v1 :=
  witness% EdenMoment.prices 6097 Zone762.valid1 Bundle0762.v1
private theorem check6097 : test 6097 Bundle0762.v1 (EdenMoment.prices 6097) pk6097.result = true := by decide +kernel
theorem ok6097 : Done EdenMoment.prices 6097 := ⟨Bundle0762.v1,pk6097,check6097⟩

private noncomputable def pk6098 : Packet EdenMoment.prices 6098 Bundle0762.v2 :=
  witness% EdenMoment.prices 6098 Zone762.valid2 Bundle0762.v2
private theorem check6098 : test 6098 Bundle0762.v2 (EdenMoment.prices 6098) pk6098.result = true := by decide +kernel
theorem ok6098 : Done EdenMoment.prices 6098 := ⟨Bundle0762.v2,pk6098,check6098⟩

private noncomputable def pk6099 : Packet EdenMoment.prices 6099 Bundle0762.v3 :=
  witness% EdenMoment.prices 6099 Zone762.valid3 Bundle0762.v3
private theorem check6099 : test 6099 Bundle0762.v3 (EdenMoment.prices 6099) pk6099.result = true := by decide +kernel
theorem ok6099 : Done EdenMoment.prices 6099 := ⟨Bundle0762.v3,pk6099,check6099⟩
theorem ready : Complete prices 6096 6100 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6096) (EdenMoment.single ok6097)) (EdenMoment.merge (EdenMoment.single ok6098) (EdenMoment.single ok6099)))
end TiltSeg1524
#print axioms TiltSeg1524.ready
