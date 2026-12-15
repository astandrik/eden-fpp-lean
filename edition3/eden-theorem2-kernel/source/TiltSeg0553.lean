import TiltDB
import TiltImport
import Zone0276
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0553

private noncomputable def pk2212 : Packet EdenMoment.prices 2212 Bundle0276.v4 :=
  witness% EdenMoment.prices 2212 Zone276.valid4 Bundle0276.v4
private theorem check2212 : test 2212 Bundle0276.v4 (EdenMoment.prices 2212) pk2212.result = true := by decide +kernel
theorem ok2212 : Done EdenMoment.prices 2212 := ⟨Bundle0276.v4,pk2212,check2212⟩

private noncomputable def pk2213 : Packet EdenMoment.prices 2213 Bundle0276.v5 :=
  witness% EdenMoment.prices 2213 Zone276.valid5 Bundle0276.v5
private theorem check2213 : test 2213 Bundle0276.v5 (EdenMoment.prices 2213) pk2213.result = true := by decide +kernel
theorem ok2213 : Done EdenMoment.prices 2213 := ⟨Bundle0276.v5,pk2213,check2213⟩

private noncomputable def pk2214 : Packet EdenMoment.prices 2214 Bundle0276.v6 :=
  witness% EdenMoment.prices 2214 Zone276.valid6 Bundle0276.v6
private theorem check2214 : test 2214 Bundle0276.v6 (EdenMoment.prices 2214) pk2214.result = true := by decide +kernel
theorem ok2214 : Done EdenMoment.prices 2214 := ⟨Bundle0276.v6,pk2214,check2214⟩

private noncomputable def pk2215 : Packet EdenMoment.prices 2215 Bundle0276.v7 :=
  witness% EdenMoment.prices 2215 Zone276.valid7 Bundle0276.v7
private theorem check2215 : test 2215 Bundle0276.v7 (EdenMoment.prices 2215) pk2215.result = true := by decide +kernel
theorem ok2215 : Done EdenMoment.prices 2215 := ⟨Bundle0276.v7,pk2215,check2215⟩
theorem ready : Complete prices 2212 2216 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2212) (EdenMoment.single ok2213)) (EdenMoment.merge (EdenMoment.single ok2214) (EdenMoment.single ok2215)))
end TiltSeg0553
#print axioms TiltSeg0553.ready
