import TiltDB
import TiltImport
import Zone0293
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0586

private noncomputable def pk2344 : Packet EdenMoment.prices 2344 Bundle0293.v0 :=
  witness% EdenMoment.prices 2344 Zone293.valid0 Bundle0293.v0
private theorem check2344 : test 2344 Bundle0293.v0 (EdenMoment.prices 2344) pk2344.result = true := by decide +kernel
theorem ok2344 : Done EdenMoment.prices 2344 := ⟨Bundle0293.v0,pk2344,check2344⟩

private noncomputable def pk2345 : Packet EdenMoment.prices 2345 Bundle0293.v1 :=
  witness% EdenMoment.prices 2345 Zone293.valid1 Bundle0293.v1
private theorem check2345 : test 2345 Bundle0293.v1 (EdenMoment.prices 2345) pk2345.result = true := by decide +kernel
theorem ok2345 : Done EdenMoment.prices 2345 := ⟨Bundle0293.v1,pk2345,check2345⟩

private noncomputable def pk2346 : Packet EdenMoment.prices 2346 Bundle0293.v2 :=
  witness% EdenMoment.prices 2346 Zone293.valid2 Bundle0293.v2
private theorem check2346 : test 2346 Bundle0293.v2 (EdenMoment.prices 2346) pk2346.result = true := by decide +kernel
theorem ok2346 : Done EdenMoment.prices 2346 := ⟨Bundle0293.v2,pk2346,check2346⟩

private noncomputable def pk2347 : Packet EdenMoment.prices 2347 Bundle0293.v3 :=
  witness% EdenMoment.prices 2347 Zone293.valid3 Bundle0293.v3
private theorem check2347 : test 2347 Bundle0293.v3 (EdenMoment.prices 2347) pk2347.result = true := by decide +kernel
theorem ok2347 : Done EdenMoment.prices 2347 := ⟨Bundle0293.v3,pk2347,check2347⟩
theorem ready : Complete prices 2344 2348 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2344) (EdenMoment.single ok2345)) (EdenMoment.merge (EdenMoment.single ok2346) (EdenMoment.single ok2347)))
end TiltSeg0586
#print axioms TiltSeg0586.ready
