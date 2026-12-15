import TiltDB
import TiltImport
import Zone0476
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0953

private noncomputable def pk3812 : Packet EdenMoment.prices 3812 Bundle0476.v4 :=
  witness% EdenMoment.prices 3812 Zone476.valid4 Bundle0476.v4
private theorem check3812 : test 3812 Bundle0476.v4 (EdenMoment.prices 3812) pk3812.result = true := by decide +kernel
theorem ok3812 : Done EdenMoment.prices 3812 := ⟨Bundle0476.v4,pk3812,check3812⟩

private noncomputable def pk3813 : Packet EdenMoment.prices 3813 Bundle0476.v5 :=
  witness% EdenMoment.prices 3813 Zone476.valid5 Bundle0476.v5
private theorem check3813 : test 3813 Bundle0476.v5 (EdenMoment.prices 3813) pk3813.result = true := by decide +kernel
theorem ok3813 : Done EdenMoment.prices 3813 := ⟨Bundle0476.v5,pk3813,check3813⟩

private noncomputable def pk3814 : Packet EdenMoment.prices 3814 Bundle0476.v6 :=
  witness% EdenMoment.prices 3814 Zone476.valid6 Bundle0476.v6
private theorem check3814 : test 3814 Bundle0476.v6 (EdenMoment.prices 3814) pk3814.result = true := by decide +kernel
theorem ok3814 : Done EdenMoment.prices 3814 := ⟨Bundle0476.v6,pk3814,check3814⟩

private noncomputable def pk3815 : Packet EdenMoment.prices 3815 Bundle0476.v7 :=
  witness% EdenMoment.prices 3815 Zone476.valid7 Bundle0476.v7
private theorem check3815 : test 3815 Bundle0476.v7 (EdenMoment.prices 3815) pk3815.result = true := by decide +kernel
theorem ok3815 : Done EdenMoment.prices 3815 := ⟨Bundle0476.v7,pk3815,check3815⟩
theorem ready : Complete prices 3812 3816 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3812) (EdenMoment.single ok3813)) (EdenMoment.merge (EdenMoment.single ok3814) (EdenMoment.single ok3815)))
end TiltSeg0953
#print axioms TiltSeg0953.ready
