import TiltDB
import TiltImport
import Zone0263
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0526

private noncomputable def pk2104 : Packet EdenMoment.prices 2104 Bundle0263.v0 :=
  witness% EdenMoment.prices 2104 Zone263.valid0 Bundle0263.v0
private theorem check2104 : test 2104 Bundle0263.v0 (EdenMoment.prices 2104) pk2104.result = true := by decide +kernel
theorem ok2104 : Done EdenMoment.prices 2104 := ⟨Bundle0263.v0,pk2104,check2104⟩

private noncomputable def pk2105 : Packet EdenMoment.prices 2105 Bundle0263.v1 :=
  witness% EdenMoment.prices 2105 Zone263.valid1 Bundle0263.v1
private theorem check2105 : test 2105 Bundle0263.v1 (EdenMoment.prices 2105) pk2105.result = true := by decide +kernel
theorem ok2105 : Done EdenMoment.prices 2105 := ⟨Bundle0263.v1,pk2105,check2105⟩

private noncomputable def pk2106 : Packet EdenMoment.prices 2106 Bundle0263.v2 :=
  witness% EdenMoment.prices 2106 Zone263.valid2 Bundle0263.v2
private theorem check2106 : test 2106 Bundle0263.v2 (EdenMoment.prices 2106) pk2106.result = true := by decide +kernel
theorem ok2106 : Done EdenMoment.prices 2106 := ⟨Bundle0263.v2,pk2106,check2106⟩

private noncomputable def pk2107 : Packet EdenMoment.prices 2107 Bundle0263.v3 :=
  witness% EdenMoment.prices 2107 Zone263.valid3 Bundle0263.v3
private theorem check2107 : test 2107 Bundle0263.v3 (EdenMoment.prices 2107) pk2107.result = true := by decide +kernel
theorem ok2107 : Done EdenMoment.prices 2107 := ⟨Bundle0263.v3,pk2107,check2107⟩
theorem ready : Complete prices 2104 2108 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2104) (EdenMoment.single ok2105)) (EdenMoment.merge (EdenMoment.single ok2106) (EdenMoment.single ok2107)))
end TiltSeg0526
#print axioms TiltSeg0526.ready
