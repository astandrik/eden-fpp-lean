import TiltDB
import TiltImport
import Zone0156
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0313

private noncomputable def pk1252 : Packet EdenMoment.prices 1252 Bundle0156.v4 :=
  witness% EdenMoment.prices 1252 Zone156.valid4 Bundle0156.v4
private theorem check1252 : test 1252 Bundle0156.v4 (EdenMoment.prices 1252) pk1252.result = true := by decide +kernel
theorem ok1252 : Done EdenMoment.prices 1252 := ⟨Bundle0156.v4,pk1252,check1252⟩

private noncomputable def pk1253 : Packet EdenMoment.prices 1253 Bundle0156.v5 :=
  witness% EdenMoment.prices 1253 Zone156.valid5 Bundle0156.v5
private theorem check1253 : test 1253 Bundle0156.v5 (EdenMoment.prices 1253) pk1253.result = true := by decide +kernel
theorem ok1253 : Done EdenMoment.prices 1253 := ⟨Bundle0156.v5,pk1253,check1253⟩

private noncomputable def pk1254 : Packet EdenMoment.prices 1254 Bundle0156.v6 :=
  witness% EdenMoment.prices 1254 Zone156.valid6 Bundle0156.v6
private theorem check1254 : test 1254 Bundle0156.v6 (EdenMoment.prices 1254) pk1254.result = true := by decide +kernel
theorem ok1254 : Done EdenMoment.prices 1254 := ⟨Bundle0156.v6,pk1254,check1254⟩

private noncomputable def pk1255 : Packet EdenMoment.prices 1255 Bundle0156.v7 :=
  witness% EdenMoment.prices 1255 Zone156.valid7 Bundle0156.v7
private theorem check1255 : test 1255 Bundle0156.v7 (EdenMoment.prices 1255) pk1255.result = true := by decide +kernel
theorem ok1255 : Done EdenMoment.prices 1255 := ⟨Bundle0156.v7,pk1255,check1255⟩
theorem ready : Complete prices 1252 1256 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1252) (EdenMoment.single ok1253)) (EdenMoment.merge (EdenMoment.single ok1254) (EdenMoment.single ok1255)))
end TiltSeg0313
#print axioms TiltSeg0313.ready
