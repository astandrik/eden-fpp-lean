import TiltDB
import TiltImport
import Zone0711
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1422

private noncomputable def pk5688 : Packet EdenMoment.prices 5688 Bundle0711.v0 :=
  witness% EdenMoment.prices 5688 Zone711.valid0 Bundle0711.v0
private theorem check5688 : test 5688 Bundle0711.v0 (EdenMoment.prices 5688) pk5688.result = true := by decide +kernel
theorem ok5688 : Done EdenMoment.prices 5688 := ⟨Bundle0711.v0,pk5688,check5688⟩

private noncomputable def pk5689 : Packet EdenMoment.prices 5689 Bundle0711.v1 :=
  witness% EdenMoment.prices 5689 Zone711.valid1 Bundle0711.v1
private theorem check5689 : test 5689 Bundle0711.v1 (EdenMoment.prices 5689) pk5689.result = true := by decide +kernel
theorem ok5689 : Done EdenMoment.prices 5689 := ⟨Bundle0711.v1,pk5689,check5689⟩

private noncomputable def pk5690 : Packet EdenMoment.prices 5690 Bundle0711.v2 :=
  witness% EdenMoment.prices 5690 Zone711.valid2 Bundle0711.v2
private theorem check5690 : test 5690 Bundle0711.v2 (EdenMoment.prices 5690) pk5690.result = true := by decide +kernel
theorem ok5690 : Done EdenMoment.prices 5690 := ⟨Bundle0711.v2,pk5690,check5690⟩

private noncomputable def pk5691 : Packet EdenMoment.prices 5691 Bundle0711.v3 :=
  witness% EdenMoment.prices 5691 Zone711.valid3 Bundle0711.v3
private theorem check5691 : test 5691 Bundle0711.v3 (EdenMoment.prices 5691) pk5691.result = true := by decide +kernel
theorem ok5691 : Done EdenMoment.prices 5691 := ⟨Bundle0711.v3,pk5691,check5691⟩
theorem ready : Complete prices 5688 5692 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5688) (EdenMoment.single ok5689)) (EdenMoment.merge (EdenMoment.single ok5690) (EdenMoment.single ok5691)))
end TiltSeg1422
#print axioms TiltSeg1422.ready
