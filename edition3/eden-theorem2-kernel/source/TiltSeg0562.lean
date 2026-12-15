import TiltDB
import TiltImport
import Zone0281
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0562

private noncomputable def pk2248 : Packet EdenMoment.prices 2248 Bundle0281.v0 :=
  witness% EdenMoment.prices 2248 Zone281.valid0 Bundle0281.v0
private theorem check2248 : test 2248 Bundle0281.v0 (EdenMoment.prices 2248) pk2248.result = true := by decide +kernel
theorem ok2248 : Done EdenMoment.prices 2248 := ⟨Bundle0281.v0,pk2248,check2248⟩

private noncomputable def pk2249 : Packet EdenMoment.prices 2249 Bundle0281.v1 :=
  witness% EdenMoment.prices 2249 Zone281.valid1 Bundle0281.v1
private theorem check2249 : test 2249 Bundle0281.v1 (EdenMoment.prices 2249) pk2249.result = true := by decide +kernel
theorem ok2249 : Done EdenMoment.prices 2249 := ⟨Bundle0281.v1,pk2249,check2249⟩

private noncomputable def pk2250 : Packet EdenMoment.prices 2250 Bundle0281.v2 :=
  witness% EdenMoment.prices 2250 Zone281.valid2 Bundle0281.v2
private theorem check2250 : test 2250 Bundle0281.v2 (EdenMoment.prices 2250) pk2250.result = true := by decide +kernel
theorem ok2250 : Done EdenMoment.prices 2250 := ⟨Bundle0281.v2,pk2250,check2250⟩

private noncomputable def pk2251 : Packet EdenMoment.prices 2251 Bundle0281.v3 :=
  witness% EdenMoment.prices 2251 Zone281.valid3 Bundle0281.v3
private theorem check2251 : test 2251 Bundle0281.v3 (EdenMoment.prices 2251) pk2251.result = true := by decide +kernel
theorem ok2251 : Done EdenMoment.prices 2251 := ⟨Bundle0281.v3,pk2251,check2251⟩
theorem ready : Complete prices 2248 2252 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2248) (EdenMoment.single ok2249)) (EdenMoment.merge (EdenMoment.single ok2250) (EdenMoment.single ok2251)))
end TiltSeg0562
#print axioms TiltSeg0562.ready
