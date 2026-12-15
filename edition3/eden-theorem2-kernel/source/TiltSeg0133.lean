import TiltDB
import TiltImport
import Zone0066
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0133

private noncomputable def pk532 : Packet EdenMoment.prices 532 Bundle0066.v4 :=
  witness% EdenMoment.prices 532 Zone66.valid4 Bundle0066.v4
private theorem check532 : test 532 Bundle0066.v4 (EdenMoment.prices 532) pk532.result = true := by decide +kernel
theorem ok532 : Done EdenMoment.prices 532 := ⟨Bundle0066.v4,pk532,check532⟩

private noncomputable def pk533 : Packet EdenMoment.prices 533 Bundle0066.v5 :=
  witness% EdenMoment.prices 533 Zone66.valid5 Bundle0066.v5
private theorem check533 : test 533 Bundle0066.v5 (EdenMoment.prices 533) pk533.result = true := by decide +kernel
theorem ok533 : Done EdenMoment.prices 533 := ⟨Bundle0066.v5,pk533,check533⟩

private noncomputable def pk534 : Packet EdenMoment.prices 534 Bundle0066.v6 :=
  witness% EdenMoment.prices 534 Zone66.valid6 Bundle0066.v6
private theorem check534 : test 534 Bundle0066.v6 (EdenMoment.prices 534) pk534.result = true := by decide +kernel
theorem ok534 : Done EdenMoment.prices 534 := ⟨Bundle0066.v6,pk534,check534⟩

private noncomputable def pk535 : Packet EdenMoment.prices 535 Bundle0066.v7 :=
  witness% EdenMoment.prices 535 Zone66.valid7 Bundle0066.v7
private theorem check535 : test 535 Bundle0066.v7 (EdenMoment.prices 535) pk535.result = true := by decide +kernel
theorem ok535 : Done EdenMoment.prices 535 := ⟨Bundle0066.v7,pk535,check535⟩
theorem ready : Complete prices 532 536 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok532) (EdenMoment.single ok533)) (EdenMoment.merge (EdenMoment.single ok534) (EdenMoment.single ok535)))
end TiltSeg0133
#print axioms TiltSeg0133.ready
