import TiltDB
import TiltImport
import Zone0652
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1304

private noncomputable def pk5216 : Packet EdenMoment.prices 5216 Bundle0652.v0 :=
  witness% EdenMoment.prices 5216 Zone652.valid0 Bundle0652.v0
private theorem check5216 : test 5216 Bundle0652.v0 (EdenMoment.prices 5216) pk5216.result = true := by decide +kernel
theorem ok5216 : Done EdenMoment.prices 5216 := ⟨Bundle0652.v0,pk5216,check5216⟩

private noncomputable def pk5217 : Packet EdenMoment.prices 5217 Bundle0652.v1 :=
  witness% EdenMoment.prices 5217 Zone652.valid1 Bundle0652.v1
private theorem check5217 : test 5217 Bundle0652.v1 (EdenMoment.prices 5217) pk5217.result = true := by decide +kernel
theorem ok5217 : Done EdenMoment.prices 5217 := ⟨Bundle0652.v1,pk5217,check5217⟩

private noncomputable def pk5218 : Packet EdenMoment.prices 5218 Bundle0652.v2 :=
  witness% EdenMoment.prices 5218 Zone652.valid2 Bundle0652.v2
private theorem check5218 : test 5218 Bundle0652.v2 (EdenMoment.prices 5218) pk5218.result = true := by decide +kernel
theorem ok5218 : Done EdenMoment.prices 5218 := ⟨Bundle0652.v2,pk5218,check5218⟩

private noncomputable def pk5219 : Packet EdenMoment.prices 5219 Bundle0652.v3 :=
  witness% EdenMoment.prices 5219 Zone652.valid3 Bundle0652.v3
private theorem check5219 : test 5219 Bundle0652.v3 (EdenMoment.prices 5219) pk5219.result = true := by decide +kernel
theorem ok5219 : Done EdenMoment.prices 5219 := ⟨Bundle0652.v3,pk5219,check5219⟩
theorem ready : Complete prices 5216 5220 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5216) (EdenMoment.single ok5217)) (EdenMoment.merge (EdenMoment.single ok5218) (EdenMoment.single ok5219)))
end TiltSeg1304
#print axioms TiltSeg1304.ready
