import TiltDB
import TiltImport
import Zone0600
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1200

private noncomputable def pk4800 : Packet EdenMoment.prices 4800 Bundle0600.v0 :=
  witness% EdenMoment.prices 4800 Zone600.valid0 Bundle0600.v0
private theorem check4800 : test 4800 Bundle0600.v0 (EdenMoment.prices 4800) pk4800.result = true := by decide +kernel
theorem ok4800 : Done EdenMoment.prices 4800 := ⟨Bundle0600.v0,pk4800,check4800⟩

private noncomputable def pk4801 : Packet EdenMoment.prices 4801 Bundle0600.v1 :=
  witness% EdenMoment.prices 4801 Zone600.valid1 Bundle0600.v1
private theorem check4801 : test 4801 Bundle0600.v1 (EdenMoment.prices 4801) pk4801.result = true := by decide +kernel
theorem ok4801 : Done EdenMoment.prices 4801 := ⟨Bundle0600.v1,pk4801,check4801⟩

private noncomputable def pk4802 : Packet EdenMoment.prices 4802 Bundle0600.v2 :=
  witness% EdenMoment.prices 4802 Zone600.valid2 Bundle0600.v2
private theorem check4802 : test 4802 Bundle0600.v2 (EdenMoment.prices 4802) pk4802.result = true := by decide +kernel
theorem ok4802 : Done EdenMoment.prices 4802 := ⟨Bundle0600.v2,pk4802,check4802⟩

private noncomputable def pk4803 : Packet EdenMoment.prices 4803 Bundle0600.v3 :=
  witness% EdenMoment.prices 4803 Zone600.valid3 Bundle0600.v3
private theorem check4803 : test 4803 Bundle0600.v3 (EdenMoment.prices 4803) pk4803.result = true := by decide +kernel
theorem ok4803 : Done EdenMoment.prices 4803 := ⟨Bundle0600.v3,pk4803,check4803⟩
theorem ready : Complete prices 4800 4804 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4800) (EdenMoment.single ok4801)) (EdenMoment.merge (EdenMoment.single ok4802) (EdenMoment.single ok4803)))
end TiltSeg1200
#print axioms TiltSeg1200.ready
