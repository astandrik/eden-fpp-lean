import TiltDB
import TiltImport
import Zone0292
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0584

private noncomputable def pk2336 : Packet EdenMoment.prices 2336 Bundle0292.v0 :=
  witness% EdenMoment.prices 2336 Zone292.valid0 Bundle0292.v0
private theorem check2336 : test 2336 Bundle0292.v0 (EdenMoment.prices 2336) pk2336.result = true := by decide +kernel
theorem ok2336 : Done EdenMoment.prices 2336 := ⟨Bundle0292.v0,pk2336,check2336⟩

private noncomputable def pk2337 : Packet EdenMoment.prices 2337 Bundle0292.v1 :=
  witness% EdenMoment.prices 2337 Zone292.valid1 Bundle0292.v1
private theorem check2337 : test 2337 Bundle0292.v1 (EdenMoment.prices 2337) pk2337.result = true := by decide +kernel
theorem ok2337 : Done EdenMoment.prices 2337 := ⟨Bundle0292.v1,pk2337,check2337⟩

private noncomputable def pk2338 : Packet EdenMoment.prices 2338 Bundle0292.v2 :=
  witness% EdenMoment.prices 2338 Zone292.valid2 Bundle0292.v2
private theorem check2338 : test 2338 Bundle0292.v2 (EdenMoment.prices 2338) pk2338.result = true := by decide +kernel
theorem ok2338 : Done EdenMoment.prices 2338 := ⟨Bundle0292.v2,pk2338,check2338⟩

private noncomputable def pk2339 : Packet EdenMoment.prices 2339 Bundle0292.v3 :=
  witness% EdenMoment.prices 2339 Zone292.valid3 Bundle0292.v3
private theorem check2339 : test 2339 Bundle0292.v3 (EdenMoment.prices 2339) pk2339.result = true := by decide +kernel
theorem ok2339 : Done EdenMoment.prices 2339 := ⟨Bundle0292.v3,pk2339,check2339⟩
theorem ready : Complete prices 2336 2340 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2336) (EdenMoment.single ok2337)) (EdenMoment.merge (EdenMoment.single ok2338) (EdenMoment.single ok2339)))
end TiltSeg0584
#print axioms TiltSeg0584.ready
