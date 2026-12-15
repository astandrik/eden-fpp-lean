import TiltDB
import TiltImport
import Zone0086
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0172

private noncomputable def pk688 : Packet EdenMoment.prices 688 Bundle0086.v0 :=
  witness% EdenMoment.prices 688 Zone86.valid0 Bundle0086.v0
private theorem check688 : test 688 Bundle0086.v0 (EdenMoment.prices 688) pk688.result = true := by decide +kernel
theorem ok688 : Done EdenMoment.prices 688 := ⟨Bundle0086.v0,pk688,check688⟩

private noncomputable def pk689 : Packet EdenMoment.prices 689 Bundle0086.v1 :=
  witness% EdenMoment.prices 689 Zone86.valid1 Bundle0086.v1
private theorem check689 : test 689 Bundle0086.v1 (EdenMoment.prices 689) pk689.result = true := by decide +kernel
theorem ok689 : Done EdenMoment.prices 689 := ⟨Bundle0086.v1,pk689,check689⟩

private noncomputable def pk690 : Packet EdenMoment.prices 690 Bundle0086.v2 :=
  witness% EdenMoment.prices 690 Zone86.valid2 Bundle0086.v2
private theorem check690 : test 690 Bundle0086.v2 (EdenMoment.prices 690) pk690.result = true := by decide +kernel
theorem ok690 : Done EdenMoment.prices 690 := ⟨Bundle0086.v2,pk690,check690⟩

private noncomputable def pk691 : Packet EdenMoment.prices 691 Bundle0086.v3 :=
  witness% EdenMoment.prices 691 Zone86.valid3 Bundle0086.v3
private theorem check691 : test 691 Bundle0086.v3 (EdenMoment.prices 691) pk691.result = true := by decide +kernel
theorem ok691 : Done EdenMoment.prices 691 := ⟨Bundle0086.v3,pk691,check691⟩
theorem ready : Complete prices 688 692 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok688) (EdenMoment.single ok689)) (EdenMoment.merge (EdenMoment.single ok690) (EdenMoment.single ok691)))
end TiltSeg0172
#print axioms TiltSeg0172.ready
