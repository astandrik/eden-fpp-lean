import TiltDB
import TiltImport
import Zone0076
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0152

private noncomputable def pk608 : Packet EdenMoment.prices 608 Bundle0076.v0 :=
  witness% EdenMoment.prices 608 Zone76.valid0 Bundle0076.v0
private theorem check608 : test 608 Bundle0076.v0 (EdenMoment.prices 608) pk608.result = true := by decide +kernel
theorem ok608 : Done EdenMoment.prices 608 := ⟨Bundle0076.v0,pk608,check608⟩

private noncomputable def pk609 : Packet EdenMoment.prices 609 Bundle0076.v1 :=
  witness% EdenMoment.prices 609 Zone76.valid1 Bundle0076.v1
private theorem check609 : test 609 Bundle0076.v1 (EdenMoment.prices 609) pk609.result = true := by decide +kernel
theorem ok609 : Done EdenMoment.prices 609 := ⟨Bundle0076.v1,pk609,check609⟩

private noncomputable def pk610 : Packet EdenMoment.prices 610 Bundle0076.v2 :=
  witness% EdenMoment.prices 610 Zone76.valid2 Bundle0076.v2
private theorem check610 : test 610 Bundle0076.v2 (EdenMoment.prices 610) pk610.result = true := by decide +kernel
theorem ok610 : Done EdenMoment.prices 610 := ⟨Bundle0076.v2,pk610,check610⟩

private noncomputable def pk611 : Packet EdenMoment.prices 611 Bundle0076.v3 :=
  witness% EdenMoment.prices 611 Zone76.valid3 Bundle0076.v3
private theorem check611 : test 611 Bundle0076.v3 (EdenMoment.prices 611) pk611.result = true := by decide +kernel
theorem ok611 : Done EdenMoment.prices 611 := ⟨Bundle0076.v3,pk611,check611⟩
theorem ready : Complete prices 608 612 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok608) (EdenMoment.single ok609)) (EdenMoment.merge (EdenMoment.single ok610) (EdenMoment.single ok611)))
end TiltSeg0152
#print axioms TiltSeg0152.ready
