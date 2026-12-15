import TiltDB
import TiltImport
import Zone0264
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0529

private noncomputable def pk2116 : Packet EdenMoment.prices 2116 Bundle0264.v4 :=
  witness% EdenMoment.prices 2116 Zone264.valid4 Bundle0264.v4
private theorem check2116 : test 2116 Bundle0264.v4 (EdenMoment.prices 2116) pk2116.result = true := by decide +kernel
theorem ok2116 : Done EdenMoment.prices 2116 := ⟨Bundle0264.v4,pk2116,check2116⟩

private noncomputable def pk2117 : Packet EdenMoment.prices 2117 Bundle0264.v5 :=
  witness% EdenMoment.prices 2117 Zone264.valid5 Bundle0264.v5
private theorem check2117 : test 2117 Bundle0264.v5 (EdenMoment.prices 2117) pk2117.result = true := by decide +kernel
theorem ok2117 : Done EdenMoment.prices 2117 := ⟨Bundle0264.v5,pk2117,check2117⟩

private noncomputable def pk2118 : Packet EdenMoment.prices 2118 Bundle0264.v6 :=
  witness% EdenMoment.prices 2118 Zone264.valid6 Bundle0264.v6
private theorem check2118 : test 2118 Bundle0264.v6 (EdenMoment.prices 2118) pk2118.result = true := by decide +kernel
theorem ok2118 : Done EdenMoment.prices 2118 := ⟨Bundle0264.v6,pk2118,check2118⟩

private noncomputable def pk2119 : Packet EdenMoment.prices 2119 Bundle0264.v7 :=
  witness% EdenMoment.prices 2119 Zone264.valid7 Bundle0264.v7
private theorem check2119 : test 2119 Bundle0264.v7 (EdenMoment.prices 2119) pk2119.result = true := by decide +kernel
theorem ok2119 : Done EdenMoment.prices 2119 := ⟨Bundle0264.v7,pk2119,check2119⟩
theorem ready : Complete prices 2116 2120 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2116) (EdenMoment.single ok2117)) (EdenMoment.merge (EdenMoment.single ok2118) (EdenMoment.single ok2119)))
end TiltSeg0529
#print axioms TiltSeg0529.ready
