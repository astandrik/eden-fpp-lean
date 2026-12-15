import TiltDB
import TiltImport
import Zone0569
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1138

private noncomputable def pk4552 : Packet EdenMoment.prices 4552 Bundle0569.v0 :=
  witness% EdenMoment.prices 4552 Zone569.valid0 Bundle0569.v0
private theorem check4552 : test 4552 Bundle0569.v0 (EdenMoment.prices 4552) pk4552.result = true := by decide +kernel
theorem ok4552 : Done EdenMoment.prices 4552 := ⟨Bundle0569.v0,pk4552,check4552⟩

private noncomputable def pk4553 : Packet EdenMoment.prices 4553 Bundle0569.v1 :=
  witness% EdenMoment.prices 4553 Zone569.valid1 Bundle0569.v1
private theorem check4553 : test 4553 Bundle0569.v1 (EdenMoment.prices 4553) pk4553.result = true := by decide +kernel
theorem ok4553 : Done EdenMoment.prices 4553 := ⟨Bundle0569.v1,pk4553,check4553⟩

private noncomputable def pk4554 : Packet EdenMoment.prices 4554 Bundle0569.v2 :=
  witness% EdenMoment.prices 4554 Zone569.valid2 Bundle0569.v2
private theorem check4554 : test 4554 Bundle0569.v2 (EdenMoment.prices 4554) pk4554.result = true := by decide +kernel
theorem ok4554 : Done EdenMoment.prices 4554 := ⟨Bundle0569.v2,pk4554,check4554⟩

private noncomputable def pk4555 : Packet EdenMoment.prices 4555 Bundle0569.v3 :=
  witness% EdenMoment.prices 4555 Zone569.valid3 Bundle0569.v3
private theorem check4555 : test 4555 Bundle0569.v3 (EdenMoment.prices 4555) pk4555.result = true := by decide +kernel
theorem ok4555 : Done EdenMoment.prices 4555 := ⟨Bundle0569.v3,pk4555,check4555⟩
theorem ready : Complete prices 4552 4556 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4552) (EdenMoment.single ok4553)) (EdenMoment.merge (EdenMoment.single ok4554) (EdenMoment.single ok4555)))
end TiltSeg1138
#print axioms TiltSeg1138.ready
