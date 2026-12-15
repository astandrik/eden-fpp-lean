import TiltDB
import TiltImport
import Zone0266
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0533

private noncomputable def pk2132 : Packet EdenMoment.prices 2132 Bundle0266.v4 :=
  witness% EdenMoment.prices 2132 Zone266.valid4 Bundle0266.v4
private theorem check2132 : test 2132 Bundle0266.v4 (EdenMoment.prices 2132) pk2132.result = true := by decide +kernel
theorem ok2132 : Done EdenMoment.prices 2132 := ⟨Bundle0266.v4,pk2132,check2132⟩

private noncomputable def pk2133 : Packet EdenMoment.prices 2133 Bundle0266.v5 :=
  witness% EdenMoment.prices 2133 Zone266.valid5 Bundle0266.v5
private theorem check2133 : test 2133 Bundle0266.v5 (EdenMoment.prices 2133) pk2133.result = true := by decide +kernel
theorem ok2133 : Done EdenMoment.prices 2133 := ⟨Bundle0266.v5,pk2133,check2133⟩

private noncomputable def pk2134 : Packet EdenMoment.prices 2134 Bundle0266.v6 :=
  witness% EdenMoment.prices 2134 Zone266.valid6 Bundle0266.v6
private theorem check2134 : test 2134 Bundle0266.v6 (EdenMoment.prices 2134) pk2134.result = true := by decide +kernel
theorem ok2134 : Done EdenMoment.prices 2134 := ⟨Bundle0266.v6,pk2134,check2134⟩

private noncomputable def pk2135 : Packet EdenMoment.prices 2135 Bundle0266.v7 :=
  witness% EdenMoment.prices 2135 Zone266.valid7 Bundle0266.v7
private theorem check2135 : test 2135 Bundle0266.v7 (EdenMoment.prices 2135) pk2135.result = true := by decide +kernel
theorem ok2135 : Done EdenMoment.prices 2135 := ⟨Bundle0266.v7,pk2135,check2135⟩
theorem ready : Complete prices 2132 2136 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2132) (EdenMoment.single ok2133)) (EdenMoment.merge (EdenMoment.single ok2134) (EdenMoment.single ok2135)))
end TiltSeg0533
#print axioms TiltSeg0533.ready
