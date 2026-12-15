import TiltDB
import TiltImport
import Zone0468
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0936

private noncomputable def pk3744 : Packet EdenMoment.prices 3744 Bundle0468.v0 :=
  witness% EdenMoment.prices 3744 Zone468.valid0 Bundle0468.v0
private theorem check3744 : test 3744 Bundle0468.v0 (EdenMoment.prices 3744) pk3744.result = true := by decide +kernel
theorem ok3744 : Done EdenMoment.prices 3744 := ⟨Bundle0468.v0,pk3744,check3744⟩

private noncomputable def pk3745 : Packet EdenMoment.prices 3745 Bundle0468.v1 :=
  witness% EdenMoment.prices 3745 Zone468.valid1 Bundle0468.v1
private theorem check3745 : test 3745 Bundle0468.v1 (EdenMoment.prices 3745) pk3745.result = true := by decide +kernel
theorem ok3745 : Done EdenMoment.prices 3745 := ⟨Bundle0468.v1,pk3745,check3745⟩

private noncomputable def pk3746 : Packet EdenMoment.prices 3746 Bundle0468.v2 :=
  witness% EdenMoment.prices 3746 Zone468.valid2 Bundle0468.v2
private theorem check3746 : test 3746 Bundle0468.v2 (EdenMoment.prices 3746) pk3746.result = true := by decide +kernel
theorem ok3746 : Done EdenMoment.prices 3746 := ⟨Bundle0468.v2,pk3746,check3746⟩

private noncomputable def pk3747 : Packet EdenMoment.prices 3747 Bundle0468.v3 :=
  witness% EdenMoment.prices 3747 Zone468.valid3 Bundle0468.v3
private theorem check3747 : test 3747 Bundle0468.v3 (EdenMoment.prices 3747) pk3747.result = true := by decide +kernel
theorem ok3747 : Done EdenMoment.prices 3747 := ⟨Bundle0468.v3,pk3747,check3747⟩
theorem ready : Complete prices 3744 3748 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3744) (EdenMoment.single ok3745)) (EdenMoment.merge (EdenMoment.single ok3746) (EdenMoment.single ok3747)))
end TiltSeg0936
#print axioms TiltSeg0936.ready
