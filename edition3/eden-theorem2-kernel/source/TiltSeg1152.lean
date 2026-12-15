import TiltDB
import TiltImport
import Zone0576
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1152

private noncomputable def pk4608 : Packet EdenMoment.prices 4608 Bundle0576.v0 :=
  witness% EdenMoment.prices 4608 Zone576.valid0 Bundle0576.v0
private theorem check4608 : test 4608 Bundle0576.v0 (EdenMoment.prices 4608) pk4608.result = true := by decide +kernel
theorem ok4608 : Done EdenMoment.prices 4608 := ⟨Bundle0576.v0,pk4608,check4608⟩

private noncomputable def pk4609 : Packet EdenMoment.prices 4609 Bundle0576.v1 :=
  witness% EdenMoment.prices 4609 Zone576.valid1 Bundle0576.v1
private theorem check4609 : test 4609 Bundle0576.v1 (EdenMoment.prices 4609) pk4609.result = true := by decide +kernel
theorem ok4609 : Done EdenMoment.prices 4609 := ⟨Bundle0576.v1,pk4609,check4609⟩

private noncomputable def pk4610 : Packet EdenMoment.prices 4610 Bundle0576.v2 :=
  witness% EdenMoment.prices 4610 Zone576.valid2 Bundle0576.v2
private theorem check4610 : test 4610 Bundle0576.v2 (EdenMoment.prices 4610) pk4610.result = true := by decide +kernel
theorem ok4610 : Done EdenMoment.prices 4610 := ⟨Bundle0576.v2,pk4610,check4610⟩

private noncomputable def pk4611 : Packet EdenMoment.prices 4611 Bundle0576.v3 :=
  witness% EdenMoment.prices 4611 Zone576.valid3 Bundle0576.v3
private theorem check4611 : test 4611 Bundle0576.v3 (EdenMoment.prices 4611) pk4611.result = true := by decide +kernel
theorem ok4611 : Done EdenMoment.prices 4611 := ⟨Bundle0576.v3,pk4611,check4611⟩
theorem ready : Complete prices 4608 4612 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4608) (EdenMoment.single ok4609)) (EdenMoment.merge (EdenMoment.single ok4610) (EdenMoment.single ok4611)))
end TiltSeg1152
#print axioms TiltSeg1152.ready
