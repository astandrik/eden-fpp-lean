import TiltDB
import TiltImport
import Zone0156
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0312

private noncomputable def pk1248 : Packet EdenMoment.prices 1248 Bundle0156.v0 :=
  witness% EdenMoment.prices 1248 Zone156.valid0 Bundle0156.v0
private theorem check1248 : test 1248 Bundle0156.v0 (EdenMoment.prices 1248) pk1248.result = true := by decide +kernel
theorem ok1248 : Done EdenMoment.prices 1248 := ⟨Bundle0156.v0,pk1248,check1248⟩

private noncomputable def pk1249 : Packet EdenMoment.prices 1249 Bundle0156.v1 :=
  witness% EdenMoment.prices 1249 Zone156.valid1 Bundle0156.v1
private theorem check1249 : test 1249 Bundle0156.v1 (EdenMoment.prices 1249) pk1249.result = true := by decide +kernel
theorem ok1249 : Done EdenMoment.prices 1249 := ⟨Bundle0156.v1,pk1249,check1249⟩

private noncomputable def pk1250 : Packet EdenMoment.prices 1250 Bundle0156.v2 :=
  witness% EdenMoment.prices 1250 Zone156.valid2 Bundle0156.v2
private theorem check1250 : test 1250 Bundle0156.v2 (EdenMoment.prices 1250) pk1250.result = true := by decide +kernel
theorem ok1250 : Done EdenMoment.prices 1250 := ⟨Bundle0156.v2,pk1250,check1250⟩

private noncomputable def pk1251 : Packet EdenMoment.prices 1251 Bundle0156.v3 :=
  witness% EdenMoment.prices 1251 Zone156.valid3 Bundle0156.v3
private theorem check1251 : test 1251 Bundle0156.v3 (EdenMoment.prices 1251) pk1251.result = true := by decide +kernel
theorem ok1251 : Done EdenMoment.prices 1251 := ⟨Bundle0156.v3,pk1251,check1251⟩
theorem ready : Complete prices 1248 1252 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1248) (EdenMoment.single ok1249)) (EdenMoment.merge (EdenMoment.single ok1250) (EdenMoment.single ok1251)))
end TiltSeg0312
#print axioms TiltSeg0312.ready
