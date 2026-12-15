import TiltDB
import TiltImport
import Zone0191
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0383

private noncomputable def pk1532 : Packet EdenMoment.prices 1532 Bundle0191.v4 :=
  witness% EdenMoment.prices 1532 Zone191.valid4 Bundle0191.v4
private theorem check1532 : test 1532 Bundle0191.v4 (EdenMoment.prices 1532) pk1532.result = true := by decide +kernel
theorem ok1532 : Done EdenMoment.prices 1532 := ⟨Bundle0191.v4,pk1532,check1532⟩

private noncomputable def pk1533 : Packet EdenMoment.prices 1533 Bundle0191.v5 :=
  witness% EdenMoment.prices 1533 Zone191.valid5 Bundle0191.v5
private theorem check1533 : test 1533 Bundle0191.v5 (EdenMoment.prices 1533) pk1533.result = true := by decide +kernel
theorem ok1533 : Done EdenMoment.prices 1533 := ⟨Bundle0191.v5,pk1533,check1533⟩

private noncomputable def pk1534 : Packet EdenMoment.prices 1534 Bundle0191.v6 :=
  witness% EdenMoment.prices 1534 Zone191.valid6 Bundle0191.v6
private theorem check1534 : test 1534 Bundle0191.v6 (EdenMoment.prices 1534) pk1534.result = true := by decide +kernel
theorem ok1534 : Done EdenMoment.prices 1534 := ⟨Bundle0191.v6,pk1534,check1534⟩

private noncomputable def pk1535 : Packet EdenMoment.prices 1535 Bundle0191.v7 :=
  witness% EdenMoment.prices 1535 Zone191.valid7 Bundle0191.v7
private theorem check1535 : test 1535 Bundle0191.v7 (EdenMoment.prices 1535) pk1535.result = true := by decide +kernel
theorem ok1535 : Done EdenMoment.prices 1535 := ⟨Bundle0191.v7,pk1535,check1535⟩
theorem ready : Complete prices 1532 1536 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1532) (EdenMoment.single ok1533)) (EdenMoment.merge (EdenMoment.single ok1534) (EdenMoment.single ok1535)))
end TiltSeg0383
#print axioms TiltSeg0383.ready
