import TiltDB
import TiltImport
import Zone0132
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0265

private noncomputable def pk1060 : Packet EdenMoment.prices 1060 Bundle0132.v4 :=
  witness% EdenMoment.prices 1060 Zone132.valid4 Bundle0132.v4
private theorem check1060 : test 1060 Bundle0132.v4 (EdenMoment.prices 1060) pk1060.result = true := by decide +kernel
theorem ok1060 : Done EdenMoment.prices 1060 := ⟨Bundle0132.v4,pk1060,check1060⟩

private noncomputable def pk1061 : Packet EdenMoment.prices 1061 Bundle0132.v5 :=
  witness% EdenMoment.prices 1061 Zone132.valid5 Bundle0132.v5
private theorem check1061 : test 1061 Bundle0132.v5 (EdenMoment.prices 1061) pk1061.result = true := by decide +kernel
theorem ok1061 : Done EdenMoment.prices 1061 := ⟨Bundle0132.v5,pk1061,check1061⟩

private noncomputable def pk1062 : Packet EdenMoment.prices 1062 Bundle0132.v6 :=
  witness% EdenMoment.prices 1062 Zone132.valid6 Bundle0132.v6
private theorem check1062 : test 1062 Bundle0132.v6 (EdenMoment.prices 1062) pk1062.result = true := by decide +kernel
theorem ok1062 : Done EdenMoment.prices 1062 := ⟨Bundle0132.v6,pk1062,check1062⟩

private noncomputable def pk1063 : Packet EdenMoment.prices 1063 Bundle0132.v7 :=
  witness% EdenMoment.prices 1063 Zone132.valid7 Bundle0132.v7
private theorem check1063 : test 1063 Bundle0132.v7 (EdenMoment.prices 1063) pk1063.result = true := by decide +kernel
theorem ok1063 : Done EdenMoment.prices 1063 := ⟨Bundle0132.v7,pk1063,check1063⟩
theorem ready : Complete prices 1060 1064 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1060) (EdenMoment.single ok1061)) (EdenMoment.merge (EdenMoment.single ok1062) (EdenMoment.single ok1063)))
end TiltSeg0265
#print axioms TiltSeg0265.ready
