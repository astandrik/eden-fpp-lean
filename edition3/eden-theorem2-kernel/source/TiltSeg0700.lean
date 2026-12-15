import TiltDB
import TiltImport
import Zone0350
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0700

private noncomputable def pk2800 : Packet EdenMoment.prices 2800 Bundle0350.v0 :=
  witness% EdenMoment.prices 2800 Zone350.valid0 Bundle0350.v0
private theorem check2800 : test 2800 Bundle0350.v0 (EdenMoment.prices 2800) pk2800.result = true := by decide +kernel
theorem ok2800 : Done EdenMoment.prices 2800 := ⟨Bundle0350.v0,pk2800,check2800⟩

private noncomputable def pk2801 : Packet EdenMoment.prices 2801 Bundle0350.v1 :=
  witness% EdenMoment.prices 2801 Zone350.valid1 Bundle0350.v1
private theorem check2801 : test 2801 Bundle0350.v1 (EdenMoment.prices 2801) pk2801.result = true := by decide +kernel
theorem ok2801 : Done EdenMoment.prices 2801 := ⟨Bundle0350.v1,pk2801,check2801⟩

private noncomputable def pk2802 : Packet EdenMoment.prices 2802 Bundle0350.v2 :=
  witness% EdenMoment.prices 2802 Zone350.valid2 Bundle0350.v2
private theorem check2802 : test 2802 Bundle0350.v2 (EdenMoment.prices 2802) pk2802.result = true := by decide +kernel
theorem ok2802 : Done EdenMoment.prices 2802 := ⟨Bundle0350.v2,pk2802,check2802⟩

private noncomputable def pk2803 : Packet EdenMoment.prices 2803 Bundle0350.v3 :=
  witness% EdenMoment.prices 2803 Zone350.valid3 Bundle0350.v3
private theorem check2803 : test 2803 Bundle0350.v3 (EdenMoment.prices 2803) pk2803.result = true := by decide +kernel
theorem ok2803 : Done EdenMoment.prices 2803 := ⟨Bundle0350.v3,pk2803,check2803⟩
theorem ready : Complete prices 2800 2804 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2800) (EdenMoment.single ok2801)) (EdenMoment.merge (EdenMoment.single ok2802) (EdenMoment.single ok2803)))
end TiltSeg0700
#print axioms TiltSeg0700.ready
