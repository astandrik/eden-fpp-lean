import TiltDB
import TiltImport
import Zone0201
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0402

private noncomputable def pk1608 : Packet EdenMoment.prices 1608 Bundle0201.v0 :=
  witness% EdenMoment.prices 1608 Zone201.valid0 Bundle0201.v0
private theorem check1608 : test 1608 Bundle0201.v0 (EdenMoment.prices 1608) pk1608.result = true := by decide +kernel
theorem ok1608 : Done EdenMoment.prices 1608 := ⟨Bundle0201.v0,pk1608,check1608⟩

private noncomputable def pk1609 : Packet EdenMoment.prices 1609 Bundle0201.v1 :=
  witness% EdenMoment.prices 1609 Zone201.valid1 Bundle0201.v1
private theorem check1609 : test 1609 Bundle0201.v1 (EdenMoment.prices 1609) pk1609.result = true := by decide +kernel
theorem ok1609 : Done EdenMoment.prices 1609 := ⟨Bundle0201.v1,pk1609,check1609⟩

private noncomputable def pk1610 : Packet EdenMoment.prices 1610 Bundle0201.v2 :=
  witness% EdenMoment.prices 1610 Zone201.valid2 Bundle0201.v2
private theorem check1610 : test 1610 Bundle0201.v2 (EdenMoment.prices 1610) pk1610.result = true := by decide +kernel
theorem ok1610 : Done EdenMoment.prices 1610 := ⟨Bundle0201.v2,pk1610,check1610⟩

private noncomputable def pk1611 : Packet EdenMoment.prices 1611 Bundle0201.v3 :=
  witness% EdenMoment.prices 1611 Zone201.valid3 Bundle0201.v3
private theorem check1611 : test 1611 Bundle0201.v3 (EdenMoment.prices 1611) pk1611.result = true := by decide +kernel
theorem ok1611 : Done EdenMoment.prices 1611 := ⟨Bundle0201.v3,pk1611,check1611⟩
theorem ready : Complete prices 1608 1612 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1608) (EdenMoment.single ok1609)) (EdenMoment.merge (EdenMoment.single ok1610) (EdenMoment.single ok1611)))
end TiltSeg0402
#print axioms TiltSeg0402.ready
