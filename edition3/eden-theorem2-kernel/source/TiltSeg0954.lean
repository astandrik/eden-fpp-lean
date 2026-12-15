import TiltDB
import TiltImport
import Zone0477
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0954

private noncomputable def pk3816 : Packet EdenMoment.prices 3816 Bundle0477.v0 :=
  witness% EdenMoment.prices 3816 Zone477.valid0 Bundle0477.v0
private theorem check3816 : test 3816 Bundle0477.v0 (EdenMoment.prices 3816) pk3816.result = true := by decide +kernel
theorem ok3816 : Done EdenMoment.prices 3816 := ⟨Bundle0477.v0,pk3816,check3816⟩

private noncomputable def pk3817 : Packet EdenMoment.prices 3817 Bundle0477.v1 :=
  witness% EdenMoment.prices 3817 Zone477.valid1 Bundle0477.v1
private theorem check3817 : test 3817 Bundle0477.v1 (EdenMoment.prices 3817) pk3817.result = true := by decide +kernel
theorem ok3817 : Done EdenMoment.prices 3817 := ⟨Bundle0477.v1,pk3817,check3817⟩

private noncomputable def pk3818 : Packet EdenMoment.prices 3818 Bundle0477.v2 :=
  witness% EdenMoment.prices 3818 Zone477.valid2 Bundle0477.v2
private theorem check3818 : test 3818 Bundle0477.v2 (EdenMoment.prices 3818) pk3818.result = true := by decide +kernel
theorem ok3818 : Done EdenMoment.prices 3818 := ⟨Bundle0477.v2,pk3818,check3818⟩

private noncomputable def pk3819 : Packet EdenMoment.prices 3819 Bundle0477.v3 :=
  witness% EdenMoment.prices 3819 Zone477.valid3 Bundle0477.v3
private theorem check3819 : test 3819 Bundle0477.v3 (EdenMoment.prices 3819) pk3819.result = true := by decide +kernel
theorem ok3819 : Done EdenMoment.prices 3819 := ⟨Bundle0477.v3,pk3819,check3819⟩
theorem ready : Complete prices 3816 3820 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3816) (EdenMoment.single ok3817)) (EdenMoment.merge (EdenMoment.single ok3818) (EdenMoment.single ok3819)))
end TiltSeg0954
#print axioms TiltSeg0954.ready
