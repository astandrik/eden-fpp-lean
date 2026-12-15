import TiltDB
import TiltImport
import Zone0793
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1586

private noncomputable def pk6344 : Packet EdenMoment.prices 6344 Bundle0793.v0 :=
  witness% EdenMoment.prices 6344 Zone793.valid0 Bundle0793.v0
private theorem check6344 : test 6344 Bundle0793.v0 (EdenMoment.prices 6344) pk6344.result = true := by decide +kernel
theorem ok6344 : Done EdenMoment.prices 6344 := ⟨Bundle0793.v0,pk6344,check6344⟩

private noncomputable def pk6345 : Packet EdenMoment.prices 6345 Bundle0793.v1 :=
  witness% EdenMoment.prices 6345 Zone793.valid1 Bundle0793.v1
private theorem check6345 : test 6345 Bundle0793.v1 (EdenMoment.prices 6345) pk6345.result = true := by decide +kernel
theorem ok6345 : Done EdenMoment.prices 6345 := ⟨Bundle0793.v1,pk6345,check6345⟩

private noncomputable def pk6346 : Packet EdenMoment.prices 6346 Bundle0793.v2 :=
  witness% EdenMoment.prices 6346 Zone793.valid2 Bundle0793.v2
private theorem check6346 : test 6346 Bundle0793.v2 (EdenMoment.prices 6346) pk6346.result = true := by decide +kernel
theorem ok6346 : Done EdenMoment.prices 6346 := ⟨Bundle0793.v2,pk6346,check6346⟩

private noncomputable def pk6347 : Packet EdenMoment.prices 6347 Bundle0793.v3 :=
  witness% EdenMoment.prices 6347 Zone793.valid3 Bundle0793.v3
private theorem check6347 : test 6347 Bundle0793.v3 (EdenMoment.prices 6347) pk6347.result = true := by decide +kernel
theorem ok6347 : Done EdenMoment.prices 6347 := ⟨Bundle0793.v3,pk6347,check6347⟩
theorem ready : Complete prices 6344 6348 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6344) (EdenMoment.single ok6345)) (EdenMoment.merge (EdenMoment.single ok6346) (EdenMoment.single ok6347)))
end TiltSeg1586
#print axioms TiltSeg1586.ready
