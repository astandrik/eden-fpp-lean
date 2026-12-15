import TiltDB
import TiltImport
import Zone0475
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0951

private noncomputable def pk3804 : Packet EdenMoment.prices 3804 Bundle0475.v4 :=
  witness% EdenMoment.prices 3804 Zone475.valid4 Bundle0475.v4
private theorem check3804 : test 3804 Bundle0475.v4 (EdenMoment.prices 3804) pk3804.result = true := by decide +kernel
theorem ok3804 : Done EdenMoment.prices 3804 := ⟨Bundle0475.v4,pk3804,check3804⟩

private noncomputable def pk3805 : Packet EdenMoment.prices 3805 Bundle0475.v5 :=
  witness% EdenMoment.prices 3805 Zone475.valid5 Bundle0475.v5
private theorem check3805 : test 3805 Bundle0475.v5 (EdenMoment.prices 3805) pk3805.result = true := by decide +kernel
theorem ok3805 : Done EdenMoment.prices 3805 := ⟨Bundle0475.v5,pk3805,check3805⟩

private noncomputable def pk3806 : Packet EdenMoment.prices 3806 Bundle0475.v6 :=
  witness% EdenMoment.prices 3806 Zone475.valid6 Bundle0475.v6
private theorem check3806 : test 3806 Bundle0475.v6 (EdenMoment.prices 3806) pk3806.result = true := by decide +kernel
theorem ok3806 : Done EdenMoment.prices 3806 := ⟨Bundle0475.v6,pk3806,check3806⟩

private noncomputable def pk3807 : Packet EdenMoment.prices 3807 Bundle0475.v7 :=
  witness% EdenMoment.prices 3807 Zone475.valid7 Bundle0475.v7
private theorem check3807 : test 3807 Bundle0475.v7 (EdenMoment.prices 3807) pk3807.result = true := by decide +kernel
theorem ok3807 : Done EdenMoment.prices 3807 := ⟨Bundle0475.v7,pk3807,check3807⟩
theorem ready : Complete prices 3804 3808 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3804) (EdenMoment.single ok3805)) (EdenMoment.merge (EdenMoment.single ok3806) (EdenMoment.single ok3807)))
end TiltSeg0951
#print axioms TiltSeg0951.ready
