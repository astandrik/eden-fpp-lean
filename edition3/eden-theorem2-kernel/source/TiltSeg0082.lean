import TiltDB
import TiltImport
import Zone0041
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0082

private noncomputable def pk328 : Packet EdenMoment.prices 328 Bundle0041.v0 :=
  witness% EdenMoment.prices 328 Zone41.valid0 Bundle0041.v0
private theorem check328 : test 328 Bundle0041.v0 (EdenMoment.prices 328) pk328.result = true := by decide +kernel
theorem ok328 : Done EdenMoment.prices 328 := ⟨Bundle0041.v0,pk328,check328⟩

private noncomputable def pk329 : Packet EdenMoment.prices 329 Bundle0041.v1 :=
  witness% EdenMoment.prices 329 Zone41.valid1 Bundle0041.v1
private theorem check329 : test 329 Bundle0041.v1 (EdenMoment.prices 329) pk329.result = true := by decide +kernel
theorem ok329 : Done EdenMoment.prices 329 := ⟨Bundle0041.v1,pk329,check329⟩

private noncomputable def pk330 : Packet EdenMoment.prices 330 Bundle0041.v2 :=
  witness% EdenMoment.prices 330 Zone41.valid2 Bundle0041.v2
private theorem check330 : test 330 Bundle0041.v2 (EdenMoment.prices 330) pk330.result = true := by decide +kernel
theorem ok330 : Done EdenMoment.prices 330 := ⟨Bundle0041.v2,pk330,check330⟩

private noncomputable def pk331 : Packet EdenMoment.prices 331 Bundle0041.v3 :=
  witness% EdenMoment.prices 331 Zone41.valid3 Bundle0041.v3
private theorem check331 : test 331 Bundle0041.v3 (EdenMoment.prices 331) pk331.result = true := by decide +kernel
theorem ok331 : Done EdenMoment.prices 331 := ⟨Bundle0041.v3,pk331,check331⟩
theorem ready : Complete prices 328 332 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok328) (EdenMoment.single ok329)) (EdenMoment.merge (EdenMoment.single ok330) (EdenMoment.single ok331)))
end TiltSeg0082
#print axioms TiltSeg0082.ready
