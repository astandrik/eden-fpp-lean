import TiltDB
import TiltImport
import Zone0471
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0942

private noncomputable def pk3768 : Packet EdenMoment.prices 3768 Bundle0471.v0 :=
  witness% EdenMoment.prices 3768 Zone471.valid0 Bundle0471.v0
private theorem check3768 : test 3768 Bundle0471.v0 (EdenMoment.prices 3768) pk3768.result = true := by decide +kernel
theorem ok3768 : Done EdenMoment.prices 3768 := ⟨Bundle0471.v0,pk3768,check3768⟩

private noncomputable def pk3769 : Packet EdenMoment.prices 3769 Bundle0471.v1 :=
  witness% EdenMoment.prices 3769 Zone471.valid1 Bundle0471.v1
private theorem check3769 : test 3769 Bundle0471.v1 (EdenMoment.prices 3769) pk3769.result = true := by decide +kernel
theorem ok3769 : Done EdenMoment.prices 3769 := ⟨Bundle0471.v1,pk3769,check3769⟩

private noncomputable def pk3770 : Packet EdenMoment.prices 3770 Bundle0471.v2 :=
  witness% EdenMoment.prices 3770 Zone471.valid2 Bundle0471.v2
private theorem check3770 : test 3770 Bundle0471.v2 (EdenMoment.prices 3770) pk3770.result = true := by decide +kernel
theorem ok3770 : Done EdenMoment.prices 3770 := ⟨Bundle0471.v2,pk3770,check3770⟩

private noncomputable def pk3771 : Packet EdenMoment.prices 3771 Bundle0471.v3 :=
  witness% EdenMoment.prices 3771 Zone471.valid3 Bundle0471.v3
private theorem check3771 : test 3771 Bundle0471.v3 (EdenMoment.prices 3771) pk3771.result = true := by decide +kernel
theorem ok3771 : Done EdenMoment.prices 3771 := ⟨Bundle0471.v3,pk3771,check3771⟩
theorem ready : Complete prices 3768 3772 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3768) (EdenMoment.single ok3769)) (EdenMoment.merge (EdenMoment.single ok3770) (EdenMoment.single ok3771)))
end TiltSeg0942
#print axioms TiltSeg0942.ready
