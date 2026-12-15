import TiltDB
import TiltImport
import Zone0148
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0297

private noncomputable def pk1188 : Packet EdenMoment.prices 1188 Bundle0148.v4 :=
  witness% EdenMoment.prices 1188 Zone148.valid4 Bundle0148.v4
private theorem check1188 : test 1188 Bundle0148.v4 (EdenMoment.prices 1188) pk1188.result = true := by decide +kernel
theorem ok1188 : Done EdenMoment.prices 1188 := ⟨Bundle0148.v4,pk1188,check1188⟩

private noncomputable def pk1189 : Packet EdenMoment.prices 1189 Bundle0148.v5 :=
  witness% EdenMoment.prices 1189 Zone148.valid5 Bundle0148.v5
private theorem check1189 : test 1189 Bundle0148.v5 (EdenMoment.prices 1189) pk1189.result = true := by decide +kernel
theorem ok1189 : Done EdenMoment.prices 1189 := ⟨Bundle0148.v5,pk1189,check1189⟩

private noncomputable def pk1190 : Packet EdenMoment.prices 1190 Bundle0148.v6 :=
  witness% EdenMoment.prices 1190 Zone148.valid6 Bundle0148.v6
private theorem check1190 : test 1190 Bundle0148.v6 (EdenMoment.prices 1190) pk1190.result = true := by decide +kernel
theorem ok1190 : Done EdenMoment.prices 1190 := ⟨Bundle0148.v6,pk1190,check1190⟩

private noncomputable def pk1191 : Packet EdenMoment.prices 1191 Bundle0148.v7 :=
  witness% EdenMoment.prices 1191 Zone148.valid7 Bundle0148.v7
private theorem check1191 : test 1191 Bundle0148.v7 (EdenMoment.prices 1191) pk1191.result = true := by decide +kernel
theorem ok1191 : Done EdenMoment.prices 1191 := ⟨Bundle0148.v7,pk1191,check1191⟩
theorem ready : Complete prices 1188 1192 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1188) (EdenMoment.single ok1189)) (EdenMoment.merge (EdenMoment.single ok1190) (EdenMoment.single ok1191)))
end TiltSeg0297
#print axioms TiltSeg0297.ready
