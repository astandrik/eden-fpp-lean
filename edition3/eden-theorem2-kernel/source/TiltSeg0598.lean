import TiltDB
import TiltImport
import Zone0299
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0598

private noncomputable def pk2392 : Packet EdenMoment.prices 2392 Bundle0299.v0 :=
  witness% EdenMoment.prices 2392 Zone299.valid0 Bundle0299.v0
private theorem check2392 : test 2392 Bundle0299.v0 (EdenMoment.prices 2392) pk2392.result = true := by decide +kernel
theorem ok2392 : Done EdenMoment.prices 2392 := ⟨Bundle0299.v0,pk2392,check2392⟩

private noncomputable def pk2393 : Packet EdenMoment.prices 2393 Bundle0299.v1 :=
  witness% EdenMoment.prices 2393 Zone299.valid1 Bundle0299.v1
private theorem check2393 : test 2393 Bundle0299.v1 (EdenMoment.prices 2393) pk2393.result = true := by decide +kernel
theorem ok2393 : Done EdenMoment.prices 2393 := ⟨Bundle0299.v1,pk2393,check2393⟩

private noncomputable def pk2394 : Packet EdenMoment.prices 2394 Bundle0299.v2 :=
  witness% EdenMoment.prices 2394 Zone299.valid2 Bundle0299.v2
private theorem check2394 : test 2394 Bundle0299.v2 (EdenMoment.prices 2394) pk2394.result = true := by decide +kernel
theorem ok2394 : Done EdenMoment.prices 2394 := ⟨Bundle0299.v2,pk2394,check2394⟩

private noncomputable def pk2395 : Packet EdenMoment.prices 2395 Bundle0299.v3 :=
  witness% EdenMoment.prices 2395 Zone299.valid3 Bundle0299.v3
private theorem check2395 : test 2395 Bundle0299.v3 (EdenMoment.prices 2395) pk2395.result = true := by decide +kernel
theorem ok2395 : Done EdenMoment.prices 2395 := ⟨Bundle0299.v3,pk2395,check2395⟩
theorem ready : Complete prices 2392 2396 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2392) (EdenMoment.single ok2393)) (EdenMoment.merge (EdenMoment.single ok2394) (EdenMoment.single ok2395)))
end TiltSeg0598
#print axioms TiltSeg0598.ready
