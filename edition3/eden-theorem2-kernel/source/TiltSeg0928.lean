import TiltDB
import TiltImport
import Zone0464
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0928

private noncomputable def pk3712 : Packet EdenMoment.prices 3712 Bundle0464.v0 :=
  witness% EdenMoment.prices 3712 Zone464.valid0 Bundle0464.v0
private theorem check3712 : test 3712 Bundle0464.v0 (EdenMoment.prices 3712) pk3712.result = true := by decide +kernel
theorem ok3712 : Done EdenMoment.prices 3712 := ⟨Bundle0464.v0,pk3712,check3712⟩

private noncomputable def pk3713 : Packet EdenMoment.prices 3713 Bundle0464.v1 :=
  witness% EdenMoment.prices 3713 Zone464.valid1 Bundle0464.v1
private theorem check3713 : test 3713 Bundle0464.v1 (EdenMoment.prices 3713) pk3713.result = true := by decide +kernel
theorem ok3713 : Done EdenMoment.prices 3713 := ⟨Bundle0464.v1,pk3713,check3713⟩

private noncomputable def pk3714 : Packet EdenMoment.prices 3714 Bundle0464.v2 :=
  witness% EdenMoment.prices 3714 Zone464.valid2 Bundle0464.v2
private theorem check3714 : test 3714 Bundle0464.v2 (EdenMoment.prices 3714) pk3714.result = true := by decide +kernel
theorem ok3714 : Done EdenMoment.prices 3714 := ⟨Bundle0464.v2,pk3714,check3714⟩

private noncomputable def pk3715 : Packet EdenMoment.prices 3715 Bundle0464.v3 :=
  witness% EdenMoment.prices 3715 Zone464.valid3 Bundle0464.v3
private theorem check3715 : test 3715 Bundle0464.v3 (EdenMoment.prices 3715) pk3715.result = true := by decide +kernel
theorem ok3715 : Done EdenMoment.prices 3715 := ⟨Bundle0464.v3,pk3715,check3715⟩
theorem ready : Complete prices 3712 3716 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3712) (EdenMoment.single ok3713)) (EdenMoment.merge (EdenMoment.single ok3714) (EdenMoment.single ok3715)))
end TiltSeg0928
#print axioms TiltSeg0928.ready
