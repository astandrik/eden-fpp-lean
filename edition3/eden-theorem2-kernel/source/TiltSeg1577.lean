import TiltDB
import TiltImport
import Zone0788
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1577

private noncomputable def pk6308 : Packet EdenMoment.prices 6308 Bundle0788.v4 :=
  witness% EdenMoment.prices 6308 Zone788.valid4 Bundle0788.v4
private theorem check6308 : test 6308 Bundle0788.v4 (EdenMoment.prices 6308) pk6308.result = true := by decide +kernel
theorem ok6308 : Done EdenMoment.prices 6308 := ⟨Bundle0788.v4,pk6308,check6308⟩

private noncomputable def pk6309 : Packet EdenMoment.prices 6309 Bundle0788.v5 :=
  witness% EdenMoment.prices 6309 Zone788.valid5 Bundle0788.v5
private theorem check6309 : test 6309 Bundle0788.v5 (EdenMoment.prices 6309) pk6309.result = true := by decide +kernel
theorem ok6309 : Done EdenMoment.prices 6309 := ⟨Bundle0788.v5,pk6309,check6309⟩

private noncomputable def pk6310 : Packet EdenMoment.prices 6310 Bundle0788.v6 :=
  witness% EdenMoment.prices 6310 Zone788.valid6 Bundle0788.v6
private theorem check6310 : test 6310 Bundle0788.v6 (EdenMoment.prices 6310) pk6310.result = true := by decide +kernel
theorem ok6310 : Done EdenMoment.prices 6310 := ⟨Bundle0788.v6,pk6310,check6310⟩

private noncomputable def pk6311 : Packet EdenMoment.prices 6311 Bundle0788.v7 :=
  witness% EdenMoment.prices 6311 Zone788.valid7 Bundle0788.v7
private theorem check6311 : test 6311 Bundle0788.v7 (EdenMoment.prices 6311) pk6311.result = true := by decide +kernel
theorem ok6311 : Done EdenMoment.prices 6311 := ⟨Bundle0788.v7,pk6311,check6311⟩
theorem ready : Complete prices 6308 6312 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6308) (EdenMoment.single ok6309)) (EdenMoment.merge (EdenMoment.single ok6310) (EdenMoment.single ok6311)))
end TiltSeg1577
#print axioms TiltSeg1577.ready
