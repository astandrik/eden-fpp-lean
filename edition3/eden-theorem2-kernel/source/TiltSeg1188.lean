import TiltDB
import TiltImport
import Zone0594
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1188

private noncomputable def pk4752 : Packet EdenMoment.prices 4752 Bundle0594.v0 :=
  witness% EdenMoment.prices 4752 Zone594.valid0 Bundle0594.v0
private theorem check4752 : test 4752 Bundle0594.v0 (EdenMoment.prices 4752) pk4752.result = true := by decide +kernel
theorem ok4752 : Done EdenMoment.prices 4752 := ⟨Bundle0594.v0,pk4752,check4752⟩

private noncomputable def pk4753 : Packet EdenMoment.prices 4753 Bundle0594.v1 :=
  witness% EdenMoment.prices 4753 Zone594.valid1 Bundle0594.v1
private theorem check4753 : test 4753 Bundle0594.v1 (EdenMoment.prices 4753) pk4753.result = true := by decide +kernel
theorem ok4753 : Done EdenMoment.prices 4753 := ⟨Bundle0594.v1,pk4753,check4753⟩

private noncomputable def pk4754 : Packet EdenMoment.prices 4754 Bundle0594.v2 :=
  witness% EdenMoment.prices 4754 Zone594.valid2 Bundle0594.v2
private theorem check4754 : test 4754 Bundle0594.v2 (EdenMoment.prices 4754) pk4754.result = true := by decide +kernel
theorem ok4754 : Done EdenMoment.prices 4754 := ⟨Bundle0594.v2,pk4754,check4754⟩

private noncomputable def pk4755 : Packet EdenMoment.prices 4755 Bundle0594.v3 :=
  witness% EdenMoment.prices 4755 Zone594.valid3 Bundle0594.v3
private theorem check4755 : test 4755 Bundle0594.v3 (EdenMoment.prices 4755) pk4755.result = true := by decide +kernel
theorem ok4755 : Done EdenMoment.prices 4755 := ⟨Bundle0594.v3,pk4755,check4755⟩
theorem ready : Complete prices 4752 4756 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4752) (EdenMoment.single ok4753)) (EdenMoment.merge (EdenMoment.single ok4754) (EdenMoment.single ok4755)))
end TiltSeg1188
#print axioms TiltSeg1188.ready
