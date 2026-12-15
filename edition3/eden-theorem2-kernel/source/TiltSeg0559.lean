import TiltDB
import TiltImport
import Zone0279
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0559

private noncomputable def pk2236 : Packet EdenMoment.prices 2236 Bundle0279.v4 :=
  witness% EdenMoment.prices 2236 Zone279.valid4 Bundle0279.v4
private theorem check2236 : test 2236 Bundle0279.v4 (EdenMoment.prices 2236) pk2236.result = true := by decide +kernel
theorem ok2236 : Done EdenMoment.prices 2236 := ⟨Bundle0279.v4,pk2236,check2236⟩

private noncomputable def pk2237 : Packet EdenMoment.prices 2237 Bundle0279.v5 :=
  witness% EdenMoment.prices 2237 Zone279.valid5 Bundle0279.v5
private theorem check2237 : test 2237 Bundle0279.v5 (EdenMoment.prices 2237) pk2237.result = true := by decide +kernel
theorem ok2237 : Done EdenMoment.prices 2237 := ⟨Bundle0279.v5,pk2237,check2237⟩

private noncomputable def pk2238 : Packet EdenMoment.prices 2238 Bundle0279.v6 :=
  witness% EdenMoment.prices 2238 Zone279.valid6 Bundle0279.v6
private theorem check2238 : test 2238 Bundle0279.v6 (EdenMoment.prices 2238) pk2238.result = true := by decide +kernel
theorem ok2238 : Done EdenMoment.prices 2238 := ⟨Bundle0279.v6,pk2238,check2238⟩

private noncomputable def pk2239 : Packet EdenMoment.prices 2239 Bundle0279.v7 :=
  witness% EdenMoment.prices 2239 Zone279.valid7 Bundle0279.v7
private theorem check2239 : test 2239 Bundle0279.v7 (EdenMoment.prices 2239) pk2239.result = true := by decide +kernel
theorem ok2239 : Done EdenMoment.prices 2239 := ⟨Bundle0279.v7,pk2239,check2239⟩
theorem ready : Complete prices 2236 2240 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2236) (EdenMoment.single ok2237)) (EdenMoment.merge (EdenMoment.single ok2238) (EdenMoment.single ok2239)))
end TiltSeg0559
#print axioms TiltSeg0559.ready
