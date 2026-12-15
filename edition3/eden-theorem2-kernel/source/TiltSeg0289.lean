import TiltDB
import TiltImport
import Zone0144
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0289

private noncomputable def pk1156 : Packet EdenMoment.prices 1156 Bundle0144.v4 :=
  witness% EdenMoment.prices 1156 Zone144.valid4 Bundle0144.v4
private theorem check1156 : test 1156 Bundle0144.v4 (EdenMoment.prices 1156) pk1156.result = true := by decide +kernel
theorem ok1156 : Done EdenMoment.prices 1156 := ⟨Bundle0144.v4,pk1156,check1156⟩

private noncomputable def pk1157 : Packet EdenMoment.prices 1157 Bundle0144.v5 :=
  witness% EdenMoment.prices 1157 Zone144.valid5 Bundle0144.v5
private theorem check1157 : test 1157 Bundle0144.v5 (EdenMoment.prices 1157) pk1157.result = true := by decide +kernel
theorem ok1157 : Done EdenMoment.prices 1157 := ⟨Bundle0144.v5,pk1157,check1157⟩

private noncomputable def pk1158 : Packet EdenMoment.prices 1158 Bundle0144.v6 :=
  witness% EdenMoment.prices 1158 Zone144.valid6 Bundle0144.v6
private theorem check1158 : test 1158 Bundle0144.v6 (EdenMoment.prices 1158) pk1158.result = true := by decide +kernel
theorem ok1158 : Done EdenMoment.prices 1158 := ⟨Bundle0144.v6,pk1158,check1158⟩

private noncomputable def pk1159 : Packet EdenMoment.prices 1159 Bundle0144.v7 :=
  witness% EdenMoment.prices 1159 Zone144.valid7 Bundle0144.v7
private theorem check1159 : test 1159 Bundle0144.v7 (EdenMoment.prices 1159) pk1159.result = true := by decide +kernel
theorem ok1159 : Done EdenMoment.prices 1159 := ⟨Bundle0144.v7,pk1159,check1159⟩
theorem ready : Complete prices 1156 1160 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1156) (EdenMoment.single ok1157)) (EdenMoment.merge (EdenMoment.single ok1158) (EdenMoment.single ok1159)))
end TiltSeg0289
#print axioms TiltSeg0289.ready
