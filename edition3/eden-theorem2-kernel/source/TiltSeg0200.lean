import TiltDB
import TiltImport
import Zone0100
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0200

private noncomputable def pk800 : Packet EdenMoment.prices 800 Bundle0100.v0 :=
  witness% EdenMoment.prices 800 Zone100.valid0 Bundle0100.v0
private theorem check800 : test 800 Bundle0100.v0 (EdenMoment.prices 800) pk800.result = true := by decide +kernel
theorem ok800 : Done EdenMoment.prices 800 := ⟨Bundle0100.v0,pk800,check800⟩

private noncomputable def pk801 : Packet EdenMoment.prices 801 Bundle0100.v1 :=
  witness% EdenMoment.prices 801 Zone100.valid1 Bundle0100.v1
private theorem check801 : test 801 Bundle0100.v1 (EdenMoment.prices 801) pk801.result = true := by decide +kernel
theorem ok801 : Done EdenMoment.prices 801 := ⟨Bundle0100.v1,pk801,check801⟩

private noncomputable def pk802 : Packet EdenMoment.prices 802 Bundle0100.v2 :=
  witness% EdenMoment.prices 802 Zone100.valid2 Bundle0100.v2
private theorem check802 : test 802 Bundle0100.v2 (EdenMoment.prices 802) pk802.result = true := by decide +kernel
theorem ok802 : Done EdenMoment.prices 802 := ⟨Bundle0100.v2,pk802,check802⟩

private noncomputable def pk803 : Packet EdenMoment.prices 803 Bundle0100.v3 :=
  witness% EdenMoment.prices 803 Zone100.valid3 Bundle0100.v3
private theorem check803 : test 803 Bundle0100.v3 (EdenMoment.prices 803) pk803.result = true := by decide +kernel
theorem ok803 : Done EdenMoment.prices 803 := ⟨Bundle0100.v3,pk803,check803⟩
theorem ready : Complete prices 800 804 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok800) (EdenMoment.single ok801)) (EdenMoment.merge (EdenMoment.single ok802) (EdenMoment.single ok803)))
end TiltSeg0200
#print axioms TiltSeg0200.ready
