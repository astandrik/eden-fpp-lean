import TiltDB
import TiltImport
import Zone0296
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0593

private noncomputable def pk2372 : Packet EdenMoment.prices 2372 Bundle0296.v4 :=
  witness% EdenMoment.prices 2372 Zone296.valid4 Bundle0296.v4
private theorem check2372 : test 2372 Bundle0296.v4 (EdenMoment.prices 2372) pk2372.result = true := by decide +kernel
theorem ok2372 : Done EdenMoment.prices 2372 := ⟨Bundle0296.v4,pk2372,check2372⟩

private noncomputable def pk2373 : Packet EdenMoment.prices 2373 Bundle0296.v5 :=
  witness% EdenMoment.prices 2373 Zone296.valid5 Bundle0296.v5
private theorem check2373 : test 2373 Bundle0296.v5 (EdenMoment.prices 2373) pk2373.result = true := by decide +kernel
theorem ok2373 : Done EdenMoment.prices 2373 := ⟨Bundle0296.v5,pk2373,check2373⟩

private noncomputable def pk2374 : Packet EdenMoment.prices 2374 Bundle0296.v6 :=
  witness% EdenMoment.prices 2374 Zone296.valid6 Bundle0296.v6
private theorem check2374 : test 2374 Bundle0296.v6 (EdenMoment.prices 2374) pk2374.result = true := by decide +kernel
theorem ok2374 : Done EdenMoment.prices 2374 := ⟨Bundle0296.v6,pk2374,check2374⟩

private noncomputable def pk2375 : Packet EdenMoment.prices 2375 Bundle0296.v7 :=
  witness% EdenMoment.prices 2375 Zone296.valid7 Bundle0296.v7
private theorem check2375 : test 2375 Bundle0296.v7 (EdenMoment.prices 2375) pk2375.result = true := by decide +kernel
theorem ok2375 : Done EdenMoment.prices 2375 := ⟨Bundle0296.v7,pk2375,check2375⟩
theorem ready : Complete prices 2372 2376 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2372) (EdenMoment.single ok2373)) (EdenMoment.merge (EdenMoment.single ok2374) (EdenMoment.single ok2375)))
end TiltSeg0593
#print axioms TiltSeg0593.ready
