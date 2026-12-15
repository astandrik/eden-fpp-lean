import TiltDB
import TiltImport
import Zone0799
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1598

private noncomputable def pk6392 : Packet EdenMoment.prices 6392 Bundle0799.v0 :=
  witness% EdenMoment.prices 6392 Zone799.valid0 Bundle0799.v0
private theorem check6392 : test 6392 Bundle0799.v0 (EdenMoment.prices 6392) pk6392.result = true := by decide +kernel
theorem ok6392 : Done EdenMoment.prices 6392 := ⟨Bundle0799.v0,pk6392,check6392⟩

private noncomputable def pk6393 : Packet EdenMoment.prices 6393 Bundle0799.v1 :=
  witness% EdenMoment.prices 6393 Zone799.valid1 Bundle0799.v1
private theorem check6393 : test 6393 Bundle0799.v1 (EdenMoment.prices 6393) pk6393.result = true := by decide +kernel
theorem ok6393 : Done EdenMoment.prices 6393 := ⟨Bundle0799.v1,pk6393,check6393⟩

private noncomputable def pk6394 : Packet EdenMoment.prices 6394 Bundle0799.v2 :=
  witness% EdenMoment.prices 6394 Zone799.valid2 Bundle0799.v2
private theorem check6394 : test 6394 Bundle0799.v2 (EdenMoment.prices 6394) pk6394.result = true := by decide +kernel
theorem ok6394 : Done EdenMoment.prices 6394 := ⟨Bundle0799.v2,pk6394,check6394⟩

private noncomputable def pk6395 : Packet EdenMoment.prices 6395 Bundle0799.v3 :=
  witness% EdenMoment.prices 6395 Zone799.valid3 Bundle0799.v3
private theorem check6395 : test 6395 Bundle0799.v3 (EdenMoment.prices 6395) pk6395.result = true := by decide +kernel
theorem ok6395 : Done EdenMoment.prices 6395 := ⟨Bundle0799.v3,pk6395,check6395⟩
theorem ready : Complete prices 6392 6396 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6392) (EdenMoment.single ok6393)) (EdenMoment.merge (EdenMoment.single ok6394) (EdenMoment.single ok6395)))
end TiltSeg1598
#print axioms TiltSeg1598.ready
