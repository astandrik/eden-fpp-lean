import TiltDB
import TiltImport
import Zone0458
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0917

private noncomputable def pk3668 : Packet EdenMoment.prices 3668 Bundle0458.v4 :=
  witness% EdenMoment.prices 3668 Zone458.valid4 Bundle0458.v4
private theorem check3668 : test 3668 Bundle0458.v4 (EdenMoment.prices 3668) pk3668.result = true := by decide +kernel
theorem ok3668 : Done EdenMoment.prices 3668 := ⟨Bundle0458.v4,pk3668,check3668⟩

private noncomputable def pk3669 : Packet EdenMoment.prices 3669 Bundle0458.v5 :=
  witness% EdenMoment.prices 3669 Zone458.valid5 Bundle0458.v5
private theorem check3669 : test 3669 Bundle0458.v5 (EdenMoment.prices 3669) pk3669.result = true := by decide +kernel
theorem ok3669 : Done EdenMoment.prices 3669 := ⟨Bundle0458.v5,pk3669,check3669⟩

private noncomputable def pk3670 : Packet EdenMoment.prices 3670 Bundle0458.v6 :=
  witness% EdenMoment.prices 3670 Zone458.valid6 Bundle0458.v6
private theorem check3670 : test 3670 Bundle0458.v6 (EdenMoment.prices 3670) pk3670.result = true := by decide +kernel
theorem ok3670 : Done EdenMoment.prices 3670 := ⟨Bundle0458.v6,pk3670,check3670⟩

private noncomputable def pk3671 : Packet EdenMoment.prices 3671 Bundle0458.v7 :=
  witness% EdenMoment.prices 3671 Zone458.valid7 Bundle0458.v7
private theorem check3671 : test 3671 Bundle0458.v7 (EdenMoment.prices 3671) pk3671.result = true := by decide +kernel
theorem ok3671 : Done EdenMoment.prices 3671 := ⟨Bundle0458.v7,pk3671,check3671⟩
theorem ready : Complete prices 3668 3672 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3668) (EdenMoment.single ok3669)) (EdenMoment.merge (EdenMoment.single ok3670) (EdenMoment.single ok3671)))
end TiltSeg0917
#print axioms TiltSeg0917.ready
