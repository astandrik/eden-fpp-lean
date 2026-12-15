import TiltDB
import TiltImport
import Zone0326
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0652

private noncomputable def pk2608 : Packet EdenMoment.prices 2608 Bundle0326.v0 :=
  witness% EdenMoment.prices 2608 Zone326.valid0 Bundle0326.v0
private theorem check2608 : test 2608 Bundle0326.v0 (EdenMoment.prices 2608) pk2608.result = true := by decide +kernel
theorem ok2608 : Done EdenMoment.prices 2608 := ⟨Bundle0326.v0,pk2608,check2608⟩

private noncomputable def pk2609 : Packet EdenMoment.prices 2609 Bundle0326.v1 :=
  witness% EdenMoment.prices 2609 Zone326.valid1 Bundle0326.v1
private theorem check2609 : test 2609 Bundle0326.v1 (EdenMoment.prices 2609) pk2609.result = true := by decide +kernel
theorem ok2609 : Done EdenMoment.prices 2609 := ⟨Bundle0326.v1,pk2609,check2609⟩

private noncomputable def pk2610 : Packet EdenMoment.prices 2610 Bundle0326.v2 :=
  witness% EdenMoment.prices 2610 Zone326.valid2 Bundle0326.v2
private theorem check2610 : test 2610 Bundle0326.v2 (EdenMoment.prices 2610) pk2610.result = true := by decide +kernel
theorem ok2610 : Done EdenMoment.prices 2610 := ⟨Bundle0326.v2,pk2610,check2610⟩

private noncomputable def pk2611 : Packet EdenMoment.prices 2611 Bundle0326.v3 :=
  witness% EdenMoment.prices 2611 Zone326.valid3 Bundle0326.v3
private theorem check2611 : test 2611 Bundle0326.v3 (EdenMoment.prices 2611) pk2611.result = true := by decide +kernel
theorem ok2611 : Done EdenMoment.prices 2611 := ⟨Bundle0326.v3,pk2611,check2611⟩
theorem ready : Complete prices 2608 2612 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2608) (EdenMoment.single ok2609)) (EdenMoment.merge (EdenMoment.single ok2610) (EdenMoment.single ok2611)))
end TiltSeg0652
#print axioms TiltSeg0652.ready
