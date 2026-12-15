import TiltDB
import TiltImport
import Zone0476
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0952

private noncomputable def pk3808 : Packet EdenMoment.prices 3808 Bundle0476.v0 :=
  witness% EdenMoment.prices 3808 Zone476.valid0 Bundle0476.v0
private theorem check3808 : test 3808 Bundle0476.v0 (EdenMoment.prices 3808) pk3808.result = true := by decide +kernel
theorem ok3808 : Done EdenMoment.prices 3808 := ⟨Bundle0476.v0,pk3808,check3808⟩

private noncomputable def pk3809 : Packet EdenMoment.prices 3809 Bundle0476.v1 :=
  witness% EdenMoment.prices 3809 Zone476.valid1 Bundle0476.v1
private theorem check3809 : test 3809 Bundle0476.v1 (EdenMoment.prices 3809) pk3809.result = true := by decide +kernel
theorem ok3809 : Done EdenMoment.prices 3809 := ⟨Bundle0476.v1,pk3809,check3809⟩

private noncomputable def pk3810 : Packet EdenMoment.prices 3810 Bundle0476.v2 :=
  witness% EdenMoment.prices 3810 Zone476.valid2 Bundle0476.v2
private theorem check3810 : test 3810 Bundle0476.v2 (EdenMoment.prices 3810) pk3810.result = true := by decide +kernel
theorem ok3810 : Done EdenMoment.prices 3810 := ⟨Bundle0476.v2,pk3810,check3810⟩

private noncomputable def pk3811 : Packet EdenMoment.prices 3811 Bundle0476.v3 :=
  witness% EdenMoment.prices 3811 Zone476.valid3 Bundle0476.v3
private theorem check3811 : test 3811 Bundle0476.v3 (EdenMoment.prices 3811) pk3811.result = true := by decide +kernel
theorem ok3811 : Done EdenMoment.prices 3811 := ⟨Bundle0476.v3,pk3811,check3811⟩
theorem ready : Complete prices 3808 3812 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3808) (EdenMoment.single ok3809)) (EdenMoment.merge (EdenMoment.single ok3810) (EdenMoment.single ok3811)))
end TiltSeg0952
#print axioms TiltSeg0952.ready
