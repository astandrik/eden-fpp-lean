import TiltDB
import TiltImport
import Zone0319
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0638

private noncomputable def pk2552 : Packet EdenMoment.prices 2552 Bundle0319.v0 :=
  witness% EdenMoment.prices 2552 Zone319.valid0 Bundle0319.v0
private theorem check2552 : test 2552 Bundle0319.v0 (EdenMoment.prices 2552) pk2552.result = true := by decide +kernel
theorem ok2552 : Done EdenMoment.prices 2552 := ⟨Bundle0319.v0,pk2552,check2552⟩

private noncomputable def pk2553 : Packet EdenMoment.prices 2553 Bundle0319.v1 :=
  witness% EdenMoment.prices 2553 Zone319.valid1 Bundle0319.v1
private theorem check2553 : test 2553 Bundle0319.v1 (EdenMoment.prices 2553) pk2553.result = true := by decide +kernel
theorem ok2553 : Done EdenMoment.prices 2553 := ⟨Bundle0319.v1,pk2553,check2553⟩

private noncomputable def pk2554 : Packet EdenMoment.prices 2554 Bundle0319.v2 :=
  witness% EdenMoment.prices 2554 Zone319.valid2 Bundle0319.v2
private theorem check2554 : test 2554 Bundle0319.v2 (EdenMoment.prices 2554) pk2554.result = true := by decide +kernel
theorem ok2554 : Done EdenMoment.prices 2554 := ⟨Bundle0319.v2,pk2554,check2554⟩

private noncomputable def pk2555 : Packet EdenMoment.prices 2555 Bundle0319.v3 :=
  witness% EdenMoment.prices 2555 Zone319.valid3 Bundle0319.v3
private theorem check2555 : test 2555 Bundle0319.v3 (EdenMoment.prices 2555) pk2555.result = true := by decide +kernel
theorem ok2555 : Done EdenMoment.prices 2555 := ⟨Bundle0319.v3,pk2555,check2555⟩
theorem ready : Complete prices 2552 2556 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2552) (EdenMoment.single ok2553)) (EdenMoment.merge (EdenMoment.single ok2554) (EdenMoment.single ok2555)))
end TiltSeg0638
#print axioms TiltSeg0638.ready
