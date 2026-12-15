import TiltDB
import TiltImport
import Zone0668
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1336

private noncomputable def pk5344 : Packet EdenMoment.prices 5344 Bundle0668.v0 :=
  witness% EdenMoment.prices 5344 Zone668.valid0 Bundle0668.v0
private theorem check5344 : test 5344 Bundle0668.v0 (EdenMoment.prices 5344) pk5344.result = true := by decide +kernel
theorem ok5344 : Done EdenMoment.prices 5344 := ⟨Bundle0668.v0,pk5344,check5344⟩

private noncomputable def pk5345 : Packet EdenMoment.prices 5345 Bundle0668.v1 :=
  witness% EdenMoment.prices 5345 Zone668.valid1 Bundle0668.v1
private theorem check5345 : test 5345 Bundle0668.v1 (EdenMoment.prices 5345) pk5345.result = true := by decide +kernel
theorem ok5345 : Done EdenMoment.prices 5345 := ⟨Bundle0668.v1,pk5345,check5345⟩

private noncomputable def pk5346 : Packet EdenMoment.prices 5346 Bundle0668.v2 :=
  witness% EdenMoment.prices 5346 Zone668.valid2 Bundle0668.v2
private theorem check5346 : test 5346 Bundle0668.v2 (EdenMoment.prices 5346) pk5346.result = true := by decide +kernel
theorem ok5346 : Done EdenMoment.prices 5346 := ⟨Bundle0668.v2,pk5346,check5346⟩

private noncomputable def pk5347 : Packet EdenMoment.prices 5347 Bundle0668.v3 :=
  witness% EdenMoment.prices 5347 Zone668.valid3 Bundle0668.v3
private theorem check5347 : test 5347 Bundle0668.v3 (EdenMoment.prices 5347) pk5347.result = true := by decide +kernel
theorem ok5347 : Done EdenMoment.prices 5347 := ⟨Bundle0668.v3,pk5347,check5347⟩
theorem ready : Complete prices 5344 5348 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5344) (EdenMoment.single ok5345)) (EdenMoment.merge (EdenMoment.single ok5346) (EdenMoment.single ok5347)))
end TiltSeg1336
#print axioms TiltSeg1336.ready
