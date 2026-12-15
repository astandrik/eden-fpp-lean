import TiltDB
import TiltImport
import Zone0725
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1450

private noncomputable def pk5800 : Packet EdenMoment.prices 5800 Bundle0725.v0 :=
  witness% EdenMoment.prices 5800 Zone725.valid0 Bundle0725.v0
private theorem check5800 : test 5800 Bundle0725.v0 (EdenMoment.prices 5800) pk5800.result = true := by decide +kernel
theorem ok5800 : Done EdenMoment.prices 5800 := ⟨Bundle0725.v0,pk5800,check5800⟩

private noncomputable def pk5801 : Packet EdenMoment.prices 5801 Bundle0725.v1 :=
  witness% EdenMoment.prices 5801 Zone725.valid1 Bundle0725.v1
private theorem check5801 : test 5801 Bundle0725.v1 (EdenMoment.prices 5801) pk5801.result = true := by decide +kernel
theorem ok5801 : Done EdenMoment.prices 5801 := ⟨Bundle0725.v1,pk5801,check5801⟩

private noncomputable def pk5802 : Packet EdenMoment.prices 5802 Bundle0725.v2 :=
  witness% EdenMoment.prices 5802 Zone725.valid2 Bundle0725.v2
private theorem check5802 : test 5802 Bundle0725.v2 (EdenMoment.prices 5802) pk5802.result = true := by decide +kernel
theorem ok5802 : Done EdenMoment.prices 5802 := ⟨Bundle0725.v2,pk5802,check5802⟩

private noncomputable def pk5803 : Packet EdenMoment.prices 5803 Bundle0725.v3 :=
  witness% EdenMoment.prices 5803 Zone725.valid3 Bundle0725.v3
private theorem check5803 : test 5803 Bundle0725.v3 (EdenMoment.prices 5803) pk5803.result = true := by decide +kernel
theorem ok5803 : Done EdenMoment.prices 5803 := ⟨Bundle0725.v3,pk5803,check5803⟩
theorem ready : Complete prices 5800 5804 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5800) (EdenMoment.single ok5801)) (EdenMoment.merge (EdenMoment.single ok5802) (EdenMoment.single ok5803)))
end TiltSeg1450
#print axioms TiltSeg1450.ready
