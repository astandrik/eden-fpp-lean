import TiltDB
import TiltImport
import Zone0073
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0146

private noncomputable def pk584 : Packet EdenMoment.prices 584 Bundle0073.v0 :=
  witness% EdenMoment.prices 584 Zone73.valid0 Bundle0073.v0
private theorem check584 : test 584 Bundle0073.v0 (EdenMoment.prices 584) pk584.result = true := by decide +kernel
theorem ok584 : Done EdenMoment.prices 584 := ⟨Bundle0073.v0,pk584,check584⟩

private noncomputable def pk585 : Packet EdenMoment.prices 585 Bundle0073.v1 :=
  witness% EdenMoment.prices 585 Zone73.valid1 Bundle0073.v1
private theorem check585 : test 585 Bundle0073.v1 (EdenMoment.prices 585) pk585.result = true := by decide +kernel
theorem ok585 : Done EdenMoment.prices 585 := ⟨Bundle0073.v1,pk585,check585⟩

private noncomputable def pk586 : Packet EdenMoment.prices 586 Bundle0073.v2 :=
  witness% EdenMoment.prices 586 Zone73.valid2 Bundle0073.v2
private theorem check586 : test 586 Bundle0073.v2 (EdenMoment.prices 586) pk586.result = true := by decide +kernel
theorem ok586 : Done EdenMoment.prices 586 := ⟨Bundle0073.v2,pk586,check586⟩

private noncomputable def pk587 : Packet EdenMoment.prices 587 Bundle0073.v3 :=
  witness% EdenMoment.prices 587 Zone73.valid3 Bundle0073.v3
private theorem check587 : test 587 Bundle0073.v3 (EdenMoment.prices 587) pk587.result = true := by decide +kernel
theorem ok587 : Done EdenMoment.prices 587 := ⟨Bundle0073.v3,pk587,check587⟩
theorem ready : Complete prices 584 588 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok584) (EdenMoment.single ok585)) (EdenMoment.merge (EdenMoment.single ok586) (EdenMoment.single ok587)))
end TiltSeg0146
#print axioms TiltSeg0146.ready
