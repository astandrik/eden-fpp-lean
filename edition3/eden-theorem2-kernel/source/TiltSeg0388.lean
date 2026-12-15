import TiltDB
import TiltImport
import Zone0194
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0388

private noncomputable def pk1552 : Packet EdenMoment.prices 1552 Bundle0194.v0 :=
  witness% EdenMoment.prices 1552 Zone194.valid0 Bundle0194.v0
private theorem check1552 : test 1552 Bundle0194.v0 (EdenMoment.prices 1552) pk1552.result = true := by decide +kernel
theorem ok1552 : Done EdenMoment.prices 1552 := ⟨Bundle0194.v0,pk1552,check1552⟩

private noncomputable def pk1553 : Packet EdenMoment.prices 1553 Bundle0194.v1 :=
  witness% EdenMoment.prices 1553 Zone194.valid1 Bundle0194.v1
private theorem check1553 : test 1553 Bundle0194.v1 (EdenMoment.prices 1553) pk1553.result = true := by decide +kernel
theorem ok1553 : Done EdenMoment.prices 1553 := ⟨Bundle0194.v1,pk1553,check1553⟩

private noncomputable def pk1554 : Packet EdenMoment.prices 1554 Bundle0194.v2 :=
  witness% EdenMoment.prices 1554 Zone194.valid2 Bundle0194.v2
private theorem check1554 : test 1554 Bundle0194.v2 (EdenMoment.prices 1554) pk1554.result = true := by decide +kernel
theorem ok1554 : Done EdenMoment.prices 1554 := ⟨Bundle0194.v2,pk1554,check1554⟩

private noncomputable def pk1555 : Packet EdenMoment.prices 1555 Bundle0194.v3 :=
  witness% EdenMoment.prices 1555 Zone194.valid3 Bundle0194.v3
private theorem check1555 : test 1555 Bundle0194.v3 (EdenMoment.prices 1555) pk1555.result = true := by decide +kernel
theorem ok1555 : Done EdenMoment.prices 1555 := ⟨Bundle0194.v3,pk1555,check1555⟩
theorem ready : Complete prices 1552 1556 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1552) (EdenMoment.single ok1553)) (EdenMoment.merge (EdenMoment.single ok1554) (EdenMoment.single ok1555)))
end TiltSeg0388
#print axioms TiltSeg0388.ready
