import TiltDB
import TiltImport
import Zone0054
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0108

private noncomputable def pk432 : Packet EdenMoment.prices 432 Bundle0054.v0 :=
  witness% EdenMoment.prices 432 Zone54.valid0 Bundle0054.v0
private theorem check432 : test 432 Bundle0054.v0 (EdenMoment.prices 432) pk432.result = true := by decide +kernel
theorem ok432 : Done EdenMoment.prices 432 := ⟨Bundle0054.v0,pk432,check432⟩

private noncomputable def pk433 : Packet EdenMoment.prices 433 Bundle0054.v1 :=
  witness% EdenMoment.prices 433 Zone54.valid1 Bundle0054.v1
private theorem check433 : test 433 Bundle0054.v1 (EdenMoment.prices 433) pk433.result = true := by decide +kernel
theorem ok433 : Done EdenMoment.prices 433 := ⟨Bundle0054.v1,pk433,check433⟩

private noncomputable def pk434 : Packet EdenMoment.prices 434 Bundle0054.v2 :=
  witness% EdenMoment.prices 434 Zone54.valid2 Bundle0054.v2
private theorem check434 : test 434 Bundle0054.v2 (EdenMoment.prices 434) pk434.result = true := by decide +kernel
theorem ok434 : Done EdenMoment.prices 434 := ⟨Bundle0054.v2,pk434,check434⟩

private noncomputable def pk435 : Packet EdenMoment.prices 435 Bundle0054.v3 :=
  witness% EdenMoment.prices 435 Zone54.valid3 Bundle0054.v3
private theorem check435 : test 435 Bundle0054.v3 (EdenMoment.prices 435) pk435.result = true := by decide +kernel
theorem ok435 : Done EdenMoment.prices 435 := ⟨Bundle0054.v3,pk435,check435⟩
theorem ready : Complete prices 432 436 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok432) (EdenMoment.single ok433)) (EdenMoment.merge (EdenMoment.single ok434) (EdenMoment.single ok435)))
end TiltSeg0108
#print axioms TiltSeg0108.ready
