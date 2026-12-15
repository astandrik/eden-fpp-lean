import TiltDB
import TiltImport
import Zone0267
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0534

private noncomputable def pk2136 : Packet EdenMoment.prices 2136 Bundle0267.v0 :=
  witness% EdenMoment.prices 2136 Zone267.valid0 Bundle0267.v0
private theorem check2136 : test 2136 Bundle0267.v0 (EdenMoment.prices 2136) pk2136.result = true := by decide +kernel
theorem ok2136 : Done EdenMoment.prices 2136 := ⟨Bundle0267.v0,pk2136,check2136⟩

private noncomputable def pk2137 : Packet EdenMoment.prices 2137 Bundle0267.v1 :=
  witness% EdenMoment.prices 2137 Zone267.valid1 Bundle0267.v1
private theorem check2137 : test 2137 Bundle0267.v1 (EdenMoment.prices 2137) pk2137.result = true := by decide +kernel
theorem ok2137 : Done EdenMoment.prices 2137 := ⟨Bundle0267.v1,pk2137,check2137⟩

private noncomputable def pk2138 : Packet EdenMoment.prices 2138 Bundle0267.v2 :=
  witness% EdenMoment.prices 2138 Zone267.valid2 Bundle0267.v2
private theorem check2138 : test 2138 Bundle0267.v2 (EdenMoment.prices 2138) pk2138.result = true := by decide +kernel
theorem ok2138 : Done EdenMoment.prices 2138 := ⟨Bundle0267.v2,pk2138,check2138⟩

private noncomputable def pk2139 : Packet EdenMoment.prices 2139 Bundle0267.v3 :=
  witness% EdenMoment.prices 2139 Zone267.valid3 Bundle0267.v3
private theorem check2139 : test 2139 Bundle0267.v3 (EdenMoment.prices 2139) pk2139.result = true := by decide +kernel
theorem ok2139 : Done EdenMoment.prices 2139 := ⟨Bundle0267.v3,pk2139,check2139⟩
theorem ready : Complete prices 2136 2140 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2136) (EdenMoment.single ok2137)) (EdenMoment.merge (EdenMoment.single ok2138) (EdenMoment.single ok2139)))
end TiltSeg0534
#print axioms TiltSeg0534.ready
