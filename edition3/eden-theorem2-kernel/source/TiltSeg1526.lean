import TiltDB
import TiltImport
import Zone0763
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1526

private noncomputable def pk6104 : Packet EdenMoment.prices 6104 Bundle0763.v0 :=
  witness% EdenMoment.prices 6104 Zone763.valid0 Bundle0763.v0
private theorem check6104 : test 6104 Bundle0763.v0 (EdenMoment.prices 6104) pk6104.result = true := by decide +kernel
theorem ok6104 : Done EdenMoment.prices 6104 := ⟨Bundle0763.v0,pk6104,check6104⟩

private noncomputable def pk6105 : Packet EdenMoment.prices 6105 Bundle0763.v1 :=
  witness% EdenMoment.prices 6105 Zone763.valid1 Bundle0763.v1
private theorem check6105 : test 6105 Bundle0763.v1 (EdenMoment.prices 6105) pk6105.result = true := by decide +kernel
theorem ok6105 : Done EdenMoment.prices 6105 := ⟨Bundle0763.v1,pk6105,check6105⟩

private noncomputable def pk6106 : Packet EdenMoment.prices 6106 Bundle0763.v2 :=
  witness% EdenMoment.prices 6106 Zone763.valid2 Bundle0763.v2
private theorem check6106 : test 6106 Bundle0763.v2 (EdenMoment.prices 6106) pk6106.result = true := by decide +kernel
theorem ok6106 : Done EdenMoment.prices 6106 := ⟨Bundle0763.v2,pk6106,check6106⟩

private noncomputable def pk6107 : Packet EdenMoment.prices 6107 Bundle0763.v3 :=
  witness% EdenMoment.prices 6107 Zone763.valid3 Bundle0763.v3
private theorem check6107 : test 6107 Bundle0763.v3 (EdenMoment.prices 6107) pk6107.result = true := by decide +kernel
theorem ok6107 : Done EdenMoment.prices 6107 := ⟨Bundle0763.v3,pk6107,check6107⟩
theorem ready : Complete prices 6104 6108 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6104) (EdenMoment.single ok6105)) (EdenMoment.merge (EdenMoment.single ok6106) (EdenMoment.single ok6107)))
end TiltSeg1526
#print axioms TiltSeg1526.ready
