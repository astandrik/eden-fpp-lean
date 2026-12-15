import TiltDB
import TiltImport
import Zone0267
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0535

private noncomputable def pk2140 : Packet EdenMoment.prices 2140 Bundle0267.v4 :=
  witness% EdenMoment.prices 2140 Zone267.valid4 Bundle0267.v4
private theorem check2140 : test 2140 Bundle0267.v4 (EdenMoment.prices 2140) pk2140.result = true := by decide +kernel
theorem ok2140 : Done EdenMoment.prices 2140 := ⟨Bundle0267.v4,pk2140,check2140⟩

private noncomputable def pk2141 : Packet EdenMoment.prices 2141 Bundle0267.v5 :=
  witness% EdenMoment.prices 2141 Zone267.valid5 Bundle0267.v5
private theorem check2141 : test 2141 Bundle0267.v5 (EdenMoment.prices 2141) pk2141.result = true := by decide +kernel
theorem ok2141 : Done EdenMoment.prices 2141 := ⟨Bundle0267.v5,pk2141,check2141⟩

private noncomputable def pk2142 : Packet EdenMoment.prices 2142 Bundle0267.v6 :=
  witness% EdenMoment.prices 2142 Zone267.valid6 Bundle0267.v6
private theorem check2142 : test 2142 Bundle0267.v6 (EdenMoment.prices 2142) pk2142.result = true := by decide +kernel
theorem ok2142 : Done EdenMoment.prices 2142 := ⟨Bundle0267.v6,pk2142,check2142⟩

private noncomputable def pk2143 : Packet EdenMoment.prices 2143 Bundle0267.v7 :=
  witness% EdenMoment.prices 2143 Zone267.valid7 Bundle0267.v7
private theorem check2143 : test 2143 Bundle0267.v7 (EdenMoment.prices 2143) pk2143.result = true := by decide +kernel
theorem ok2143 : Done EdenMoment.prices 2143 := ⟨Bundle0267.v7,pk2143,check2143⟩
theorem ready : Complete prices 2140 2144 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2140) (EdenMoment.single ok2141)) (EdenMoment.merge (EdenMoment.single ok2142) (EdenMoment.single ok2143)))
end TiltSeg0535
#print axioms TiltSeg0535.ready
