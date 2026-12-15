import TiltDB
import TiltImport
import Zone0472
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0945

private noncomputable def pk3780 : Packet EdenMoment.prices 3780 Bundle0472.v4 :=
  witness% EdenMoment.prices 3780 Zone472.valid4 Bundle0472.v4
private theorem check3780 : test 3780 Bundle0472.v4 (EdenMoment.prices 3780) pk3780.result = true := by decide +kernel
theorem ok3780 : Done EdenMoment.prices 3780 := ⟨Bundle0472.v4,pk3780,check3780⟩

private noncomputable def pk3781 : Packet EdenMoment.prices 3781 Bundle0472.v5 :=
  witness% EdenMoment.prices 3781 Zone472.valid5 Bundle0472.v5
private theorem check3781 : test 3781 Bundle0472.v5 (EdenMoment.prices 3781) pk3781.result = true := by decide +kernel
theorem ok3781 : Done EdenMoment.prices 3781 := ⟨Bundle0472.v5,pk3781,check3781⟩

private noncomputable def pk3782 : Packet EdenMoment.prices 3782 Bundle0472.v6 :=
  witness% EdenMoment.prices 3782 Zone472.valid6 Bundle0472.v6
private theorem check3782 : test 3782 Bundle0472.v6 (EdenMoment.prices 3782) pk3782.result = true := by decide +kernel
theorem ok3782 : Done EdenMoment.prices 3782 := ⟨Bundle0472.v6,pk3782,check3782⟩

private noncomputable def pk3783 : Packet EdenMoment.prices 3783 Bundle0472.v7 :=
  witness% EdenMoment.prices 3783 Zone472.valid7 Bundle0472.v7
private theorem check3783 : test 3783 Bundle0472.v7 (EdenMoment.prices 3783) pk3783.result = true := by decide +kernel
theorem ok3783 : Done EdenMoment.prices 3783 := ⟨Bundle0472.v7,pk3783,check3783⟩
theorem ready : Complete prices 3780 3784 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3780) (EdenMoment.single ok3781)) (EdenMoment.merge (EdenMoment.single ok3782) (EdenMoment.single ok3783)))
end TiltSeg0945
#print axioms TiltSeg0945.ready
