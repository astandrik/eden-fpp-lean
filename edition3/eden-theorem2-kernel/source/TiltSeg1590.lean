import TiltDB
import TiltImport
import Zone0795
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1590

private noncomputable def pk6360 : Packet EdenMoment.prices 6360 Bundle0795.v0 :=
  witness% EdenMoment.prices 6360 Zone795.valid0 Bundle0795.v0
private theorem check6360 : test 6360 Bundle0795.v0 (EdenMoment.prices 6360) pk6360.result = true := by decide +kernel
theorem ok6360 : Done EdenMoment.prices 6360 := ⟨Bundle0795.v0,pk6360,check6360⟩

private noncomputable def pk6361 : Packet EdenMoment.prices 6361 Bundle0795.v1 :=
  witness% EdenMoment.prices 6361 Zone795.valid1 Bundle0795.v1
private theorem check6361 : test 6361 Bundle0795.v1 (EdenMoment.prices 6361) pk6361.result = true := by decide +kernel
theorem ok6361 : Done EdenMoment.prices 6361 := ⟨Bundle0795.v1,pk6361,check6361⟩

private noncomputable def pk6362 : Packet EdenMoment.prices 6362 Bundle0795.v2 :=
  witness% EdenMoment.prices 6362 Zone795.valid2 Bundle0795.v2
private theorem check6362 : test 6362 Bundle0795.v2 (EdenMoment.prices 6362) pk6362.result = true := by decide +kernel
theorem ok6362 : Done EdenMoment.prices 6362 := ⟨Bundle0795.v2,pk6362,check6362⟩

private noncomputable def pk6363 : Packet EdenMoment.prices 6363 Bundle0795.v3 :=
  witness% EdenMoment.prices 6363 Zone795.valid3 Bundle0795.v3
private theorem check6363 : test 6363 Bundle0795.v3 (EdenMoment.prices 6363) pk6363.result = true := by decide +kernel
theorem ok6363 : Done EdenMoment.prices 6363 := ⟨Bundle0795.v3,pk6363,check6363⟩
theorem ready : Complete prices 6360 6364 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6360) (EdenMoment.single ok6361)) (EdenMoment.merge (EdenMoment.single ok6362) (EdenMoment.single ok6363)))
end TiltSeg1590
#print axioms TiltSeg1590.ready
