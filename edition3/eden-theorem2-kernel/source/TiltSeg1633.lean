import TiltDB
import TiltImport
import Zone0816
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1633

private noncomputable def pk6532 : Packet EdenMoment.prices 6532 Bundle0816.v4 :=
  witness% EdenMoment.prices 6532 Zone816.valid4 Bundle0816.v4
private theorem check6532 : test 6532 Bundle0816.v4 (EdenMoment.prices 6532) pk6532.result = true := by decide +kernel
theorem ok6532 : Done EdenMoment.prices 6532 := ⟨Bundle0816.v4,pk6532,check6532⟩

private noncomputable def pk6533 : Packet EdenMoment.prices 6533 Bundle0816.v5 :=
  witness% EdenMoment.prices 6533 Zone816.valid5 Bundle0816.v5
private theorem check6533 : test 6533 Bundle0816.v5 (EdenMoment.prices 6533) pk6533.result = true := by decide +kernel
theorem ok6533 : Done EdenMoment.prices 6533 := ⟨Bundle0816.v5,pk6533,check6533⟩

private noncomputable def pk6534 : Packet EdenMoment.prices 6534 Bundle0816.v6 :=
  witness% EdenMoment.prices 6534 Zone816.valid6 Bundle0816.v6
private theorem check6534 : test 6534 Bundle0816.v6 (EdenMoment.prices 6534) pk6534.result = true := by decide +kernel
theorem ok6534 : Done EdenMoment.prices 6534 := ⟨Bundle0816.v6,pk6534,check6534⟩

private noncomputable def pk6535 : Packet EdenMoment.prices 6535 Bundle0816.v7 :=
  witness% EdenMoment.prices 6535 Zone816.valid7 Bundle0816.v7
private theorem check6535 : test 6535 Bundle0816.v7 (EdenMoment.prices 6535) pk6535.result = true := by decide +kernel
theorem ok6535 : Done EdenMoment.prices 6535 := ⟨Bundle0816.v7,pk6535,check6535⟩
theorem ready : Complete prices 6532 6536 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6532) (EdenMoment.single ok6533)) (EdenMoment.merge (EdenMoment.single ok6534) (EdenMoment.single ok6535)))
end TiltSeg1633
#print axioms TiltSeg1633.ready
