import TiltDB
import TiltImport
import Zone0301
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0603

private noncomputable def pk2412 : Packet EdenMoment.prices 2412 Bundle0301.v4 :=
  witness% EdenMoment.prices 2412 Zone301.valid4 Bundle0301.v4
private theorem check2412 : test 2412 Bundle0301.v4 (EdenMoment.prices 2412) pk2412.result = true := by decide +kernel
theorem ok2412 : Done EdenMoment.prices 2412 := ⟨Bundle0301.v4,pk2412,check2412⟩

private noncomputable def pk2413 : Packet EdenMoment.prices 2413 Bundle0301.v5 :=
  witness% EdenMoment.prices 2413 Zone301.valid5 Bundle0301.v5
private theorem check2413 : test 2413 Bundle0301.v5 (EdenMoment.prices 2413) pk2413.result = true := by decide +kernel
theorem ok2413 : Done EdenMoment.prices 2413 := ⟨Bundle0301.v5,pk2413,check2413⟩

private noncomputable def pk2414 : Packet EdenMoment.prices 2414 Bundle0301.v6 :=
  witness% EdenMoment.prices 2414 Zone301.valid6 Bundle0301.v6
private theorem check2414 : test 2414 Bundle0301.v6 (EdenMoment.prices 2414) pk2414.result = true := by decide +kernel
theorem ok2414 : Done EdenMoment.prices 2414 := ⟨Bundle0301.v6,pk2414,check2414⟩

private noncomputable def pk2415 : Packet EdenMoment.prices 2415 Bundle0301.v7 :=
  witness% EdenMoment.prices 2415 Zone301.valid7 Bundle0301.v7
private theorem check2415 : test 2415 Bundle0301.v7 (EdenMoment.prices 2415) pk2415.result = true := by decide +kernel
theorem ok2415 : Done EdenMoment.prices 2415 := ⟨Bundle0301.v7,pk2415,check2415⟩
theorem ready : Complete prices 2412 2416 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2412) (EdenMoment.single ok2413)) (EdenMoment.merge (EdenMoment.single ok2414) (EdenMoment.single ok2415)))
end TiltSeg0603
#print axioms TiltSeg0603.ready
