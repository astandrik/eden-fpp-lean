import TiltDB
import TiltImport
import Zone0543
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1086

private noncomputable def pk4344 : Packet EdenMoment.prices 4344 Bundle0543.v0 :=
  witness% EdenMoment.prices 4344 Zone543.valid0 Bundle0543.v0
private theorem check4344 : test 4344 Bundle0543.v0 (EdenMoment.prices 4344) pk4344.result = true := by decide +kernel
theorem ok4344 : Done EdenMoment.prices 4344 := ⟨Bundle0543.v0,pk4344,check4344⟩

private noncomputable def pk4345 : Packet EdenMoment.prices 4345 Bundle0543.v1 :=
  witness% EdenMoment.prices 4345 Zone543.valid1 Bundle0543.v1
private theorem check4345 : test 4345 Bundle0543.v1 (EdenMoment.prices 4345) pk4345.result = true := by decide +kernel
theorem ok4345 : Done EdenMoment.prices 4345 := ⟨Bundle0543.v1,pk4345,check4345⟩

private noncomputable def pk4346 : Packet EdenMoment.prices 4346 Bundle0543.v2 :=
  witness% EdenMoment.prices 4346 Zone543.valid2 Bundle0543.v2
private theorem check4346 : test 4346 Bundle0543.v2 (EdenMoment.prices 4346) pk4346.result = true := by decide +kernel
theorem ok4346 : Done EdenMoment.prices 4346 := ⟨Bundle0543.v2,pk4346,check4346⟩

private noncomputable def pk4347 : Packet EdenMoment.prices 4347 Bundle0543.v3 :=
  witness% EdenMoment.prices 4347 Zone543.valid3 Bundle0543.v3
private theorem check4347 : test 4347 Bundle0543.v3 (EdenMoment.prices 4347) pk4347.result = true := by decide +kernel
theorem ok4347 : Done EdenMoment.prices 4347 := ⟨Bundle0543.v3,pk4347,check4347⟩
theorem ready : Complete prices 4344 4348 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4344) (EdenMoment.single ok4345)) (EdenMoment.merge (EdenMoment.single ok4346) (EdenMoment.single ok4347)))
end TiltSeg1086
#print axioms TiltSeg1086.ready
