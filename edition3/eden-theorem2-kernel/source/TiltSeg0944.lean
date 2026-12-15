import TiltDB
import TiltImport
import Zone0472
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0944

private noncomputable def pk3776 : Packet EdenMoment.prices 3776 Bundle0472.v0 :=
  witness% EdenMoment.prices 3776 Zone472.valid0 Bundle0472.v0
private theorem check3776 : test 3776 Bundle0472.v0 (EdenMoment.prices 3776) pk3776.result = true := by decide +kernel
theorem ok3776 : Done EdenMoment.prices 3776 := ⟨Bundle0472.v0,pk3776,check3776⟩

private noncomputable def pk3777 : Packet EdenMoment.prices 3777 Bundle0472.v1 :=
  witness% EdenMoment.prices 3777 Zone472.valid1 Bundle0472.v1
private theorem check3777 : test 3777 Bundle0472.v1 (EdenMoment.prices 3777) pk3777.result = true := by decide +kernel
theorem ok3777 : Done EdenMoment.prices 3777 := ⟨Bundle0472.v1,pk3777,check3777⟩

private noncomputable def pk3778 : Packet EdenMoment.prices 3778 Bundle0472.v2 :=
  witness% EdenMoment.prices 3778 Zone472.valid2 Bundle0472.v2
private theorem check3778 : test 3778 Bundle0472.v2 (EdenMoment.prices 3778) pk3778.result = true := by decide +kernel
theorem ok3778 : Done EdenMoment.prices 3778 := ⟨Bundle0472.v2,pk3778,check3778⟩

private noncomputable def pk3779 : Packet EdenMoment.prices 3779 Bundle0472.v3 :=
  witness% EdenMoment.prices 3779 Zone472.valid3 Bundle0472.v3
private theorem check3779 : test 3779 Bundle0472.v3 (EdenMoment.prices 3779) pk3779.result = true := by decide +kernel
theorem ok3779 : Done EdenMoment.prices 3779 := ⟨Bundle0472.v3,pk3779,check3779⟩
theorem ready : Complete prices 3776 3780 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3776) (EdenMoment.single ok3777)) (EdenMoment.merge (EdenMoment.single ok3778) (EdenMoment.single ok3779)))
end TiltSeg0944
#print axioms TiltSeg0944.ready
