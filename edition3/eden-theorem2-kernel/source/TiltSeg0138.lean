import TiltDB
import TiltImport
import Zone0069
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0138

private noncomputable def pk552 : Packet EdenMoment.prices 552 Bundle0069.v0 :=
  witness% EdenMoment.prices 552 Zone69.valid0 Bundle0069.v0
private theorem check552 : test 552 Bundle0069.v0 (EdenMoment.prices 552) pk552.result = true := by decide +kernel
theorem ok552 : Done EdenMoment.prices 552 := ⟨Bundle0069.v0,pk552,check552⟩

private noncomputable def pk553 : Packet EdenMoment.prices 553 Bundle0069.v1 :=
  witness% EdenMoment.prices 553 Zone69.valid1 Bundle0069.v1
private theorem check553 : test 553 Bundle0069.v1 (EdenMoment.prices 553) pk553.result = true := by decide +kernel
theorem ok553 : Done EdenMoment.prices 553 := ⟨Bundle0069.v1,pk553,check553⟩

private noncomputable def pk554 : Packet EdenMoment.prices 554 Bundle0069.v2 :=
  witness% EdenMoment.prices 554 Zone69.valid2 Bundle0069.v2
private theorem check554 : test 554 Bundle0069.v2 (EdenMoment.prices 554) pk554.result = true := by decide +kernel
theorem ok554 : Done EdenMoment.prices 554 := ⟨Bundle0069.v2,pk554,check554⟩

private noncomputable def pk555 : Packet EdenMoment.prices 555 Bundle0069.v3 :=
  witness% EdenMoment.prices 555 Zone69.valid3 Bundle0069.v3
private theorem check555 : test 555 Bundle0069.v3 (EdenMoment.prices 555) pk555.result = true := by decide +kernel
theorem ok555 : Done EdenMoment.prices 555 := ⟨Bundle0069.v3,pk555,check555⟩
theorem ready : Complete prices 552 556 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok552) (EdenMoment.single ok553)) (EdenMoment.merge (EdenMoment.single ok554) (EdenMoment.single ok555)))
end TiltSeg0138
#print axioms TiltSeg0138.ready
