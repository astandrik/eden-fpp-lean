import TiltDB
import TiltImport
import Zone0478
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0956

private noncomputable def pk3824 : Packet EdenMoment.prices 3824 Bundle0478.v0 :=
  witness% EdenMoment.prices 3824 Zone478.valid0 Bundle0478.v0
private theorem check3824 : test 3824 Bundle0478.v0 (EdenMoment.prices 3824) pk3824.result = true := by decide +kernel
theorem ok3824 : Done EdenMoment.prices 3824 := ⟨Bundle0478.v0,pk3824,check3824⟩

private noncomputable def pk3825 : Packet EdenMoment.prices 3825 Bundle0478.v1 :=
  witness% EdenMoment.prices 3825 Zone478.valid1 Bundle0478.v1
private theorem check3825 : test 3825 Bundle0478.v1 (EdenMoment.prices 3825) pk3825.result = true := by decide +kernel
theorem ok3825 : Done EdenMoment.prices 3825 := ⟨Bundle0478.v1,pk3825,check3825⟩

private noncomputable def pk3826 : Packet EdenMoment.prices 3826 Bundle0478.v2 :=
  witness% EdenMoment.prices 3826 Zone478.valid2 Bundle0478.v2
private theorem check3826 : test 3826 Bundle0478.v2 (EdenMoment.prices 3826) pk3826.result = true := by decide +kernel
theorem ok3826 : Done EdenMoment.prices 3826 := ⟨Bundle0478.v2,pk3826,check3826⟩

private noncomputable def pk3827 : Packet EdenMoment.prices 3827 Bundle0478.v3 :=
  witness% EdenMoment.prices 3827 Zone478.valid3 Bundle0478.v3
private theorem check3827 : test 3827 Bundle0478.v3 (EdenMoment.prices 3827) pk3827.result = true := by decide +kernel
theorem ok3827 : Done EdenMoment.prices 3827 := ⟨Bundle0478.v3,pk3827,check3827⟩
theorem ready : Complete prices 3824 3828 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3824) (EdenMoment.single ok3825)) (EdenMoment.merge (EdenMoment.single ok3826) (EdenMoment.single ok3827)))
end TiltSeg0956
#print axioms TiltSeg0956.ready
