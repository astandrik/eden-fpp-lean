import TiltDB
import TiltImport
import Zone0135
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0271

private noncomputable def pk1084 : Packet EdenMoment.prices 1084 Bundle0135.v4 :=
  witness% EdenMoment.prices 1084 Zone135.valid4 Bundle0135.v4
private theorem check1084 : test 1084 Bundle0135.v4 (EdenMoment.prices 1084) pk1084.result = true := by decide +kernel
theorem ok1084 : Done EdenMoment.prices 1084 := ⟨Bundle0135.v4,pk1084,check1084⟩

private noncomputable def pk1085 : Packet EdenMoment.prices 1085 Bundle0135.v5 :=
  witness% EdenMoment.prices 1085 Zone135.valid5 Bundle0135.v5
private theorem check1085 : test 1085 Bundle0135.v5 (EdenMoment.prices 1085) pk1085.result = true := by decide +kernel
theorem ok1085 : Done EdenMoment.prices 1085 := ⟨Bundle0135.v5,pk1085,check1085⟩

private noncomputable def pk1086 : Packet EdenMoment.prices 1086 Bundle0135.v6 :=
  witness% EdenMoment.prices 1086 Zone135.valid6 Bundle0135.v6
private theorem check1086 : test 1086 Bundle0135.v6 (EdenMoment.prices 1086) pk1086.result = true := by decide +kernel
theorem ok1086 : Done EdenMoment.prices 1086 := ⟨Bundle0135.v6,pk1086,check1086⟩

private noncomputable def pk1087 : Packet EdenMoment.prices 1087 Bundle0135.v7 :=
  witness% EdenMoment.prices 1087 Zone135.valid7 Bundle0135.v7
private theorem check1087 : test 1087 Bundle0135.v7 (EdenMoment.prices 1087) pk1087.result = true := by decide +kernel
theorem ok1087 : Done EdenMoment.prices 1087 := ⟨Bundle0135.v7,pk1087,check1087⟩
theorem ready : Complete prices 1084 1088 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1084) (EdenMoment.single ok1085)) (EdenMoment.merge (EdenMoment.single ok1086) (EdenMoment.single ok1087)))
end TiltSeg0271
#print axioms TiltSeg0271.ready
