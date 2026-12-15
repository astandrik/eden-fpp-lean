import TiltDB
import TiltImport
import Zone0566
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1133

private noncomputable def pk4532 : Packet EdenMoment.prices 4532 Bundle0566.v4 :=
  witness% EdenMoment.prices 4532 Zone566.valid4 Bundle0566.v4
private theorem check4532 : test 4532 Bundle0566.v4 (EdenMoment.prices 4532) pk4532.result = true := by decide +kernel
theorem ok4532 : Done EdenMoment.prices 4532 := ⟨Bundle0566.v4,pk4532,check4532⟩

private noncomputable def pk4533 : Packet EdenMoment.prices 4533 Bundle0566.v5 :=
  witness% EdenMoment.prices 4533 Zone566.valid5 Bundle0566.v5
private theorem check4533 : test 4533 Bundle0566.v5 (EdenMoment.prices 4533) pk4533.result = true := by decide +kernel
theorem ok4533 : Done EdenMoment.prices 4533 := ⟨Bundle0566.v5,pk4533,check4533⟩

private noncomputable def pk4534 : Packet EdenMoment.prices 4534 Bundle0566.v6 :=
  witness% EdenMoment.prices 4534 Zone566.valid6 Bundle0566.v6
private theorem check4534 : test 4534 Bundle0566.v6 (EdenMoment.prices 4534) pk4534.result = true := by decide +kernel
theorem ok4534 : Done EdenMoment.prices 4534 := ⟨Bundle0566.v6,pk4534,check4534⟩

private noncomputable def pk4535 : Packet EdenMoment.prices 4535 Bundle0566.v7 :=
  witness% EdenMoment.prices 4535 Zone566.valid7 Bundle0566.v7
private theorem check4535 : test 4535 Bundle0566.v7 (EdenMoment.prices 4535) pk4535.result = true := by decide +kernel
theorem ok4535 : Done EdenMoment.prices 4535 := ⟨Bundle0566.v7,pk4535,check4535⟩
theorem ready : Complete prices 4532 4536 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4532) (EdenMoment.single ok4533)) (EdenMoment.merge (EdenMoment.single ok4534) (EdenMoment.single ok4535)))
end TiltSeg1133
#print axioms TiltSeg1133.ready
