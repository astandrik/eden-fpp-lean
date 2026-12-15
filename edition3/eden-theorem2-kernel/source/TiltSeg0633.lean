import TiltDB
import TiltImport
import Zone0316
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0633

private noncomputable def pk2532 : Packet EdenMoment.prices 2532 Bundle0316.v4 :=
  witness% EdenMoment.prices 2532 Zone316.valid4 Bundle0316.v4
private theorem check2532 : test 2532 Bundle0316.v4 (EdenMoment.prices 2532) pk2532.result = true := by decide +kernel
theorem ok2532 : Done EdenMoment.prices 2532 := ⟨Bundle0316.v4,pk2532,check2532⟩

private noncomputable def pk2533 : Packet EdenMoment.prices 2533 Bundle0316.v5 :=
  witness% EdenMoment.prices 2533 Zone316.valid5 Bundle0316.v5
private theorem check2533 : test 2533 Bundle0316.v5 (EdenMoment.prices 2533) pk2533.result = true := by decide +kernel
theorem ok2533 : Done EdenMoment.prices 2533 := ⟨Bundle0316.v5,pk2533,check2533⟩

private noncomputable def pk2534 : Packet EdenMoment.prices 2534 Bundle0316.v6 :=
  witness% EdenMoment.prices 2534 Zone316.valid6 Bundle0316.v6
private theorem check2534 : test 2534 Bundle0316.v6 (EdenMoment.prices 2534) pk2534.result = true := by decide +kernel
theorem ok2534 : Done EdenMoment.prices 2534 := ⟨Bundle0316.v6,pk2534,check2534⟩

private noncomputable def pk2535 : Packet EdenMoment.prices 2535 Bundle0316.v7 :=
  witness% EdenMoment.prices 2535 Zone316.valid7 Bundle0316.v7
private theorem check2535 : test 2535 Bundle0316.v7 (EdenMoment.prices 2535) pk2535.result = true := by decide +kernel
theorem ok2535 : Done EdenMoment.prices 2535 := ⟨Bundle0316.v7,pk2535,check2535⟩
theorem ready : Complete prices 2532 2536 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2532) (EdenMoment.single ok2533)) (EdenMoment.merge (EdenMoment.single ok2534) (EdenMoment.single ok2535)))
end TiltSeg0633
#print axioms TiltSeg0633.ready
