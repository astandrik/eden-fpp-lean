import TiltDB
import TiltImport
import Zone0517
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1035

private noncomputable def pk4140 : Packet EdenMoment.prices 4140 Bundle0517.v4 :=
  witness% EdenMoment.prices 4140 Zone517.valid4 Bundle0517.v4
private theorem check4140 : test 4140 Bundle0517.v4 (EdenMoment.prices 4140) pk4140.result = true := by decide +kernel
theorem ok4140 : Done EdenMoment.prices 4140 := ⟨Bundle0517.v4,pk4140,check4140⟩

private noncomputable def pk4141 : Packet EdenMoment.prices 4141 Bundle0517.v5 :=
  witness% EdenMoment.prices 4141 Zone517.valid5 Bundle0517.v5
private theorem check4141 : test 4141 Bundle0517.v5 (EdenMoment.prices 4141) pk4141.result = true := by decide +kernel
theorem ok4141 : Done EdenMoment.prices 4141 := ⟨Bundle0517.v5,pk4141,check4141⟩

private noncomputable def pk4142 : Packet EdenMoment.prices 4142 Bundle0517.v6 :=
  witness% EdenMoment.prices 4142 Zone517.valid6 Bundle0517.v6
private theorem check4142 : test 4142 Bundle0517.v6 (EdenMoment.prices 4142) pk4142.result = true := by decide +kernel
theorem ok4142 : Done EdenMoment.prices 4142 := ⟨Bundle0517.v6,pk4142,check4142⟩

private noncomputable def pk4143 : Packet EdenMoment.prices 4143 Bundle0517.v7 :=
  witness% EdenMoment.prices 4143 Zone517.valid7 Bundle0517.v7
private theorem check4143 : test 4143 Bundle0517.v7 (EdenMoment.prices 4143) pk4143.result = true := by decide +kernel
theorem ok4143 : Done EdenMoment.prices 4143 := ⟨Bundle0517.v7,pk4143,check4143⟩
theorem ready : Complete prices 4140 4144 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4140) (EdenMoment.single ok4141)) (EdenMoment.merge (EdenMoment.single ok4142) (EdenMoment.single ok4143)))
end TiltSeg1035
#print axioms TiltSeg1035.ready
