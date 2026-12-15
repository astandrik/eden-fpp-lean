import TiltDB
import TiltImport
import Zone0446
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0892

private noncomputable def pk3568 : Packet EdenMoment.prices 3568 Bundle0446.v0 :=
  witness% EdenMoment.prices 3568 Zone446.valid0 Bundle0446.v0
private theorem check3568 : test 3568 Bundle0446.v0 (EdenMoment.prices 3568) pk3568.result = true := by decide +kernel
theorem ok3568 : Done EdenMoment.prices 3568 := ⟨Bundle0446.v0,pk3568,check3568⟩

private noncomputable def pk3569 : Packet EdenMoment.prices 3569 Bundle0446.v1 :=
  witness% EdenMoment.prices 3569 Zone446.valid1 Bundle0446.v1
private theorem check3569 : test 3569 Bundle0446.v1 (EdenMoment.prices 3569) pk3569.result = true := by decide +kernel
theorem ok3569 : Done EdenMoment.prices 3569 := ⟨Bundle0446.v1,pk3569,check3569⟩

private noncomputable def pk3570 : Packet EdenMoment.prices 3570 Bundle0446.v2 :=
  witness% EdenMoment.prices 3570 Zone446.valid2 Bundle0446.v2
private theorem check3570 : test 3570 Bundle0446.v2 (EdenMoment.prices 3570) pk3570.result = true := by decide +kernel
theorem ok3570 : Done EdenMoment.prices 3570 := ⟨Bundle0446.v2,pk3570,check3570⟩

private noncomputable def pk3571 : Packet EdenMoment.prices 3571 Bundle0446.v3 :=
  witness% EdenMoment.prices 3571 Zone446.valid3 Bundle0446.v3
private theorem check3571 : test 3571 Bundle0446.v3 (EdenMoment.prices 3571) pk3571.result = true := by decide +kernel
theorem ok3571 : Done EdenMoment.prices 3571 := ⟨Bundle0446.v3,pk3571,check3571⟩
theorem ready : Complete prices 3568 3572 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3568) (EdenMoment.single ok3569)) (EdenMoment.merge (EdenMoment.single ok3570) (EdenMoment.single ok3571)))
end TiltSeg0892
#print axioms TiltSeg0892.ready
