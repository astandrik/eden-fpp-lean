import TiltDB
import TiltImport
import Zone0691
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1383

private noncomputable def pk5532 : Packet EdenMoment.prices 5532 Bundle0691.v4 :=
  witness% EdenMoment.prices 5532 Zone691.valid4 Bundle0691.v4
private theorem check5532 : test 5532 Bundle0691.v4 (EdenMoment.prices 5532) pk5532.result = true := by decide +kernel
theorem ok5532 : Done EdenMoment.prices 5532 := ⟨Bundle0691.v4,pk5532,check5532⟩

private noncomputable def pk5533 : Packet EdenMoment.prices 5533 Bundle0691.v5 :=
  witness% EdenMoment.prices 5533 Zone691.valid5 Bundle0691.v5
private theorem check5533 : test 5533 Bundle0691.v5 (EdenMoment.prices 5533) pk5533.result = true := by decide +kernel
theorem ok5533 : Done EdenMoment.prices 5533 := ⟨Bundle0691.v5,pk5533,check5533⟩

private noncomputable def pk5534 : Packet EdenMoment.prices 5534 Bundle0691.v6 :=
  witness% EdenMoment.prices 5534 Zone691.valid6 Bundle0691.v6
private theorem check5534 : test 5534 Bundle0691.v6 (EdenMoment.prices 5534) pk5534.result = true := by decide +kernel
theorem ok5534 : Done EdenMoment.prices 5534 := ⟨Bundle0691.v6,pk5534,check5534⟩

private noncomputable def pk5535 : Packet EdenMoment.prices 5535 Bundle0691.v7 :=
  witness% EdenMoment.prices 5535 Zone691.valid7 Bundle0691.v7
private theorem check5535 : test 5535 Bundle0691.v7 (EdenMoment.prices 5535) pk5535.result = true := by decide +kernel
theorem ok5535 : Done EdenMoment.prices 5535 := ⟨Bundle0691.v7,pk5535,check5535⟩
theorem ready : Complete prices 5532 5536 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5532) (EdenMoment.single ok5533)) (EdenMoment.merge (EdenMoment.single ok5534) (EdenMoment.single ok5535)))
end TiltSeg1383
#print axioms TiltSeg1383.ready
