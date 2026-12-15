import TiltDB
import TiltImport
import Zone0277
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0554

private noncomputable def pk2216 : Packet EdenMoment.prices 2216 Bundle0277.v0 :=
  witness% EdenMoment.prices 2216 Zone277.valid0 Bundle0277.v0
private theorem check2216 : test 2216 Bundle0277.v0 (EdenMoment.prices 2216) pk2216.result = true := by decide +kernel
theorem ok2216 : Done EdenMoment.prices 2216 := ⟨Bundle0277.v0,pk2216,check2216⟩

private noncomputable def pk2217 : Packet EdenMoment.prices 2217 Bundle0277.v1 :=
  witness% EdenMoment.prices 2217 Zone277.valid1 Bundle0277.v1
private theorem check2217 : test 2217 Bundle0277.v1 (EdenMoment.prices 2217) pk2217.result = true := by decide +kernel
theorem ok2217 : Done EdenMoment.prices 2217 := ⟨Bundle0277.v1,pk2217,check2217⟩

private noncomputable def pk2218 : Packet EdenMoment.prices 2218 Bundle0277.v2 :=
  witness% EdenMoment.prices 2218 Zone277.valid2 Bundle0277.v2
private theorem check2218 : test 2218 Bundle0277.v2 (EdenMoment.prices 2218) pk2218.result = true := by decide +kernel
theorem ok2218 : Done EdenMoment.prices 2218 := ⟨Bundle0277.v2,pk2218,check2218⟩

private noncomputable def pk2219 : Packet EdenMoment.prices 2219 Bundle0277.v3 :=
  witness% EdenMoment.prices 2219 Zone277.valid3 Bundle0277.v3
private theorem check2219 : test 2219 Bundle0277.v3 (EdenMoment.prices 2219) pk2219.result = true := by decide +kernel
theorem ok2219 : Done EdenMoment.prices 2219 := ⟨Bundle0277.v3,pk2219,check2219⟩
theorem ready : Complete prices 2216 2220 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2216) (EdenMoment.single ok2217)) (EdenMoment.merge (EdenMoment.single ok2218) (EdenMoment.single ok2219)))
end TiltSeg0554
#print axioms TiltSeg0554.ready
