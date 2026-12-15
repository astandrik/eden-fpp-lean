import TiltDB
import TiltImport
import Zone0343
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0686

private noncomputable def pk2744 : Packet EdenMoment.prices 2744 Bundle0343.v0 :=
  witness% EdenMoment.prices 2744 Zone343.valid0 Bundle0343.v0
private theorem check2744 : test 2744 Bundle0343.v0 (EdenMoment.prices 2744) pk2744.result = true := by decide +kernel
theorem ok2744 : Done EdenMoment.prices 2744 := ⟨Bundle0343.v0,pk2744,check2744⟩

private noncomputable def pk2745 : Packet EdenMoment.prices 2745 Bundle0343.v1 :=
  witness% EdenMoment.prices 2745 Zone343.valid1 Bundle0343.v1
private theorem check2745 : test 2745 Bundle0343.v1 (EdenMoment.prices 2745) pk2745.result = true := by decide +kernel
theorem ok2745 : Done EdenMoment.prices 2745 := ⟨Bundle0343.v1,pk2745,check2745⟩

private noncomputable def pk2746 : Packet EdenMoment.prices 2746 Bundle0343.v2 :=
  witness% EdenMoment.prices 2746 Zone343.valid2 Bundle0343.v2
private theorem check2746 : test 2746 Bundle0343.v2 (EdenMoment.prices 2746) pk2746.result = true := by decide +kernel
theorem ok2746 : Done EdenMoment.prices 2746 := ⟨Bundle0343.v2,pk2746,check2746⟩

private noncomputable def pk2747 : Packet EdenMoment.prices 2747 Bundle0343.v3 :=
  witness% EdenMoment.prices 2747 Zone343.valid3 Bundle0343.v3
private theorem check2747 : test 2747 Bundle0343.v3 (EdenMoment.prices 2747) pk2747.result = true := by decide +kernel
theorem ok2747 : Done EdenMoment.prices 2747 := ⟨Bundle0343.v3,pk2747,check2747⟩
theorem ready : Complete prices 2744 2748 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2744) (EdenMoment.single ok2745)) (EdenMoment.merge (EdenMoment.single ok2746) (EdenMoment.single ok2747)))
end TiltSeg0686
#print axioms TiltSeg0686.ready
