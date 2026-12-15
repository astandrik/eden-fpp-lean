import TiltDB
import TiltImport
import Zone0694
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1388

private noncomputable def pk5552 : Packet EdenMoment.prices 5552 Bundle0694.v0 :=
  witness% EdenMoment.prices 5552 Zone694.valid0 Bundle0694.v0
private theorem check5552 : test 5552 Bundle0694.v0 (EdenMoment.prices 5552) pk5552.result = true := by decide +kernel
theorem ok5552 : Done EdenMoment.prices 5552 := ⟨Bundle0694.v0,pk5552,check5552⟩

private noncomputable def pk5553 : Packet EdenMoment.prices 5553 Bundle0694.v1 :=
  witness% EdenMoment.prices 5553 Zone694.valid1 Bundle0694.v1
private theorem check5553 : test 5553 Bundle0694.v1 (EdenMoment.prices 5553) pk5553.result = true := by decide +kernel
theorem ok5553 : Done EdenMoment.prices 5553 := ⟨Bundle0694.v1,pk5553,check5553⟩

private noncomputable def pk5554 : Packet EdenMoment.prices 5554 Bundle0694.v2 :=
  witness% EdenMoment.prices 5554 Zone694.valid2 Bundle0694.v2
private theorem check5554 : test 5554 Bundle0694.v2 (EdenMoment.prices 5554) pk5554.result = true := by decide +kernel
theorem ok5554 : Done EdenMoment.prices 5554 := ⟨Bundle0694.v2,pk5554,check5554⟩

private noncomputable def pk5555 : Packet EdenMoment.prices 5555 Bundle0694.v3 :=
  witness% EdenMoment.prices 5555 Zone694.valid3 Bundle0694.v3
private theorem check5555 : test 5555 Bundle0694.v3 (EdenMoment.prices 5555) pk5555.result = true := by decide +kernel
theorem ok5555 : Done EdenMoment.prices 5555 := ⟨Bundle0694.v3,pk5555,check5555⟩
theorem ready : Complete prices 5552 5556 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5552) (EdenMoment.single ok5553)) (EdenMoment.merge (EdenMoment.single ok5554) (EdenMoment.single ok5555)))
end TiltSeg1388
#print axioms TiltSeg1388.ready
