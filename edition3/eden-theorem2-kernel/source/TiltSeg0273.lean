import TiltDB
import TiltImport
import Zone0136
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0273

private noncomputable def pk1092 : Packet EdenMoment.prices 1092 Bundle0136.v4 :=
  witness% EdenMoment.prices 1092 Zone136.valid4 Bundle0136.v4
private theorem check1092 : test 1092 Bundle0136.v4 (EdenMoment.prices 1092) pk1092.result = true := by decide +kernel
theorem ok1092 : Done EdenMoment.prices 1092 := ⟨Bundle0136.v4,pk1092,check1092⟩

private noncomputable def pk1093 : Packet EdenMoment.prices 1093 Bundle0136.v5 :=
  witness% EdenMoment.prices 1093 Zone136.valid5 Bundle0136.v5
private theorem check1093 : test 1093 Bundle0136.v5 (EdenMoment.prices 1093) pk1093.result = true := by decide +kernel
theorem ok1093 : Done EdenMoment.prices 1093 := ⟨Bundle0136.v5,pk1093,check1093⟩

private noncomputable def pk1094 : Packet EdenMoment.prices 1094 Bundle0136.v6 :=
  witness% EdenMoment.prices 1094 Zone136.valid6 Bundle0136.v6
private theorem check1094 : test 1094 Bundle0136.v6 (EdenMoment.prices 1094) pk1094.result = true := by decide +kernel
theorem ok1094 : Done EdenMoment.prices 1094 := ⟨Bundle0136.v6,pk1094,check1094⟩

private noncomputable def pk1095 : Packet EdenMoment.prices 1095 Bundle0136.v7 :=
  witness% EdenMoment.prices 1095 Zone136.valid7 Bundle0136.v7
private theorem check1095 : test 1095 Bundle0136.v7 (EdenMoment.prices 1095) pk1095.result = true := by decide +kernel
theorem ok1095 : Done EdenMoment.prices 1095 := ⟨Bundle0136.v7,pk1095,check1095⟩
theorem ready : Complete prices 1092 1096 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1092) (EdenMoment.single ok1093)) (EdenMoment.merge (EdenMoment.single ok1094) (EdenMoment.single ok1095)))
end TiltSeg0273
#print axioms TiltSeg0273.ready
