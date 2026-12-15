import TiltDB
import TiltImport
import Zone0141
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0283

private noncomputable def pk1132 : Packet EdenMoment.prices 1132 Bundle0141.v4 :=
  witness% EdenMoment.prices 1132 Zone141.valid4 Bundle0141.v4
private theorem check1132 : test 1132 Bundle0141.v4 (EdenMoment.prices 1132) pk1132.result = true := by decide +kernel
theorem ok1132 : Done EdenMoment.prices 1132 := ⟨Bundle0141.v4,pk1132,check1132⟩

private noncomputable def pk1133 : Packet EdenMoment.prices 1133 Bundle0141.v5 :=
  witness% EdenMoment.prices 1133 Zone141.valid5 Bundle0141.v5
private theorem check1133 : test 1133 Bundle0141.v5 (EdenMoment.prices 1133) pk1133.result = true := by decide +kernel
theorem ok1133 : Done EdenMoment.prices 1133 := ⟨Bundle0141.v5,pk1133,check1133⟩

private noncomputable def pk1134 : Packet EdenMoment.prices 1134 Bundle0141.v6 :=
  witness% EdenMoment.prices 1134 Zone141.valid6 Bundle0141.v6
private theorem check1134 : test 1134 Bundle0141.v6 (EdenMoment.prices 1134) pk1134.result = true := by decide +kernel
theorem ok1134 : Done EdenMoment.prices 1134 := ⟨Bundle0141.v6,pk1134,check1134⟩

private noncomputable def pk1135 : Packet EdenMoment.prices 1135 Bundle0141.v7 :=
  witness% EdenMoment.prices 1135 Zone141.valid7 Bundle0141.v7
private theorem check1135 : test 1135 Bundle0141.v7 (EdenMoment.prices 1135) pk1135.result = true := by decide +kernel
theorem ok1135 : Done EdenMoment.prices 1135 := ⟨Bundle0141.v7,pk1135,check1135⟩
theorem ready : Complete prices 1132 1136 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1132) (EdenMoment.single ok1133)) (EdenMoment.merge (EdenMoment.single ok1134) (EdenMoment.single ok1135)))
end TiltSeg0283
#print axioms TiltSeg0283.ready
