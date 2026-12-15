import TiltDB
import TiltImport
import Zone0017
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0035

private noncomputable def pk140 : Packet EdenMoment.prices 140 Bundle0017.v4 :=
  witness% EdenMoment.prices 140 Zone17.valid4 Bundle0017.v4
private theorem check140 : test 140 Bundle0017.v4 (EdenMoment.prices 140) pk140.result = true := by decide +kernel
theorem ok140 : Done EdenMoment.prices 140 := ⟨Bundle0017.v4,pk140,check140⟩

private noncomputable def pk141 : Packet EdenMoment.prices 141 Bundle0017.v5 :=
  witness% EdenMoment.prices 141 Zone17.valid5 Bundle0017.v5
private theorem check141 : test 141 Bundle0017.v5 (EdenMoment.prices 141) pk141.result = true := by decide +kernel
theorem ok141 : Done EdenMoment.prices 141 := ⟨Bundle0017.v5,pk141,check141⟩

private noncomputable def pk142 : Packet EdenMoment.prices 142 Bundle0017.v6 :=
  witness% EdenMoment.prices 142 Zone17.valid6 Bundle0017.v6
private theorem check142 : test 142 Bundle0017.v6 (EdenMoment.prices 142) pk142.result = true := by decide +kernel
theorem ok142 : Done EdenMoment.prices 142 := ⟨Bundle0017.v6,pk142,check142⟩

private noncomputable def pk143 : Packet EdenMoment.prices 143 Bundle0017.v7 :=
  witness% EdenMoment.prices 143 Zone17.valid7 Bundle0017.v7
private theorem check143 : test 143 Bundle0017.v7 (EdenMoment.prices 143) pk143.result = true := by decide +kernel
theorem ok143 : Done EdenMoment.prices 143 := ⟨Bundle0017.v7,pk143,check143⟩
theorem ready : Complete prices 140 144 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok140) (EdenMoment.single ok141)) (EdenMoment.merge (EdenMoment.single ok142) (EdenMoment.single ok143)))
end TiltSeg0035
#print axioms TiltSeg0035.ready
