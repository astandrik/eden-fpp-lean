import TiltDB
import TiltImport
import Zone0285
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0571

private noncomputable def pk2284 : Packet EdenMoment.prices 2284 Bundle0285.v4 :=
  witness% EdenMoment.prices 2284 Zone285.valid4 Bundle0285.v4
private theorem check2284 : test 2284 Bundle0285.v4 (EdenMoment.prices 2284) pk2284.result = true := by decide +kernel
theorem ok2284 : Done EdenMoment.prices 2284 := ⟨Bundle0285.v4,pk2284,check2284⟩

private noncomputable def pk2285 : Packet EdenMoment.prices 2285 Bundle0285.v5 :=
  witness% EdenMoment.prices 2285 Zone285.valid5 Bundle0285.v5
private theorem check2285 : test 2285 Bundle0285.v5 (EdenMoment.prices 2285) pk2285.result = true := by decide +kernel
theorem ok2285 : Done EdenMoment.prices 2285 := ⟨Bundle0285.v5,pk2285,check2285⟩

private noncomputable def pk2286 : Packet EdenMoment.prices 2286 Bundle0285.v6 :=
  witness% EdenMoment.prices 2286 Zone285.valid6 Bundle0285.v6
private theorem check2286 : test 2286 Bundle0285.v6 (EdenMoment.prices 2286) pk2286.result = true := by decide +kernel
theorem ok2286 : Done EdenMoment.prices 2286 := ⟨Bundle0285.v6,pk2286,check2286⟩

private noncomputable def pk2287 : Packet EdenMoment.prices 2287 Bundle0285.v7 :=
  witness% EdenMoment.prices 2287 Zone285.valid7 Bundle0285.v7
private theorem check2287 : test 2287 Bundle0285.v7 (EdenMoment.prices 2287) pk2287.result = true := by decide +kernel
theorem ok2287 : Done EdenMoment.prices 2287 := ⟨Bundle0285.v7,pk2287,check2287⟩
theorem ready : Complete prices 2284 2288 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2284) (EdenMoment.single ok2285)) (EdenMoment.merge (EdenMoment.single ok2286) (EdenMoment.single ok2287)))
end TiltSeg0571
#print axioms TiltSeg0571.ready
