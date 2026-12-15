import TiltDB
import TiltImport
import Zone0284
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0569

private noncomputable def pk2276 : Packet EdenMoment.prices 2276 Bundle0284.v4 :=
  witness% EdenMoment.prices 2276 Zone284.valid4 Bundle0284.v4
private theorem check2276 : test 2276 Bundle0284.v4 (EdenMoment.prices 2276) pk2276.result = true := by decide +kernel
theorem ok2276 : Done EdenMoment.prices 2276 := ⟨Bundle0284.v4,pk2276,check2276⟩

private noncomputable def pk2277 : Packet EdenMoment.prices 2277 Bundle0284.v5 :=
  witness% EdenMoment.prices 2277 Zone284.valid5 Bundle0284.v5
private theorem check2277 : test 2277 Bundle0284.v5 (EdenMoment.prices 2277) pk2277.result = true := by decide +kernel
theorem ok2277 : Done EdenMoment.prices 2277 := ⟨Bundle0284.v5,pk2277,check2277⟩

private noncomputable def pk2278 : Packet EdenMoment.prices 2278 Bundle0284.v6 :=
  witness% EdenMoment.prices 2278 Zone284.valid6 Bundle0284.v6
private theorem check2278 : test 2278 Bundle0284.v6 (EdenMoment.prices 2278) pk2278.result = true := by decide +kernel
theorem ok2278 : Done EdenMoment.prices 2278 := ⟨Bundle0284.v6,pk2278,check2278⟩

private noncomputable def pk2279 : Packet EdenMoment.prices 2279 Bundle0284.v7 :=
  witness% EdenMoment.prices 2279 Zone284.valid7 Bundle0284.v7
private theorem check2279 : test 2279 Bundle0284.v7 (EdenMoment.prices 2279) pk2279.result = true := by decide +kernel
theorem ok2279 : Done EdenMoment.prices 2279 := ⟨Bundle0284.v7,pk2279,check2279⟩
theorem ready : Complete prices 2276 2280 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2276) (EdenMoment.single ok2277)) (EdenMoment.merge (EdenMoment.single ok2278) (EdenMoment.single ok2279)))
end TiltSeg0569
#print axioms TiltSeg0569.ready
