import TiltDB
import TiltImport
import Zone0134
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0269

private noncomputable def pk1076 : Packet EdenMoment.prices 1076 Bundle0134.v4 :=
  witness% EdenMoment.prices 1076 Zone134.valid4 Bundle0134.v4
private theorem check1076 : test 1076 Bundle0134.v4 (EdenMoment.prices 1076) pk1076.result = true := by decide +kernel
theorem ok1076 : Done EdenMoment.prices 1076 := ⟨Bundle0134.v4,pk1076,check1076⟩

private noncomputable def pk1077 : Packet EdenMoment.prices 1077 Bundle0134.v5 :=
  witness% EdenMoment.prices 1077 Zone134.valid5 Bundle0134.v5
private theorem check1077 : test 1077 Bundle0134.v5 (EdenMoment.prices 1077) pk1077.result = true := by decide +kernel
theorem ok1077 : Done EdenMoment.prices 1077 := ⟨Bundle0134.v5,pk1077,check1077⟩

private noncomputable def pk1078 : Packet EdenMoment.prices 1078 Bundle0134.v6 :=
  witness% EdenMoment.prices 1078 Zone134.valid6 Bundle0134.v6
private theorem check1078 : test 1078 Bundle0134.v6 (EdenMoment.prices 1078) pk1078.result = true := by decide +kernel
theorem ok1078 : Done EdenMoment.prices 1078 := ⟨Bundle0134.v6,pk1078,check1078⟩

private noncomputable def pk1079 : Packet EdenMoment.prices 1079 Bundle0134.v7 :=
  witness% EdenMoment.prices 1079 Zone134.valid7 Bundle0134.v7
private theorem check1079 : test 1079 Bundle0134.v7 (EdenMoment.prices 1079) pk1079.result = true := by decide +kernel
theorem ok1079 : Done EdenMoment.prices 1079 := ⟨Bundle0134.v7,pk1079,check1079⟩
theorem ready : Complete prices 1076 1080 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1076) (EdenMoment.single ok1077)) (EdenMoment.merge (EdenMoment.single ok1078) (EdenMoment.single ok1079)))
end TiltSeg0269
#print axioms TiltSeg0269.ready
