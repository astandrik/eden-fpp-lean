import TiltDB
import TiltImport
import Zone0322
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0644

private noncomputable def pk2576 : Packet EdenMoment.prices 2576 Bundle0322.v0 :=
  witness% EdenMoment.prices 2576 Zone322.valid0 Bundle0322.v0
private theorem check2576 : test 2576 Bundle0322.v0 (EdenMoment.prices 2576) pk2576.result = true := by decide +kernel
theorem ok2576 : Done EdenMoment.prices 2576 := ⟨Bundle0322.v0,pk2576,check2576⟩

private noncomputable def pk2577 : Packet EdenMoment.prices 2577 Bundle0322.v1 :=
  witness% EdenMoment.prices 2577 Zone322.valid1 Bundle0322.v1
private theorem check2577 : test 2577 Bundle0322.v1 (EdenMoment.prices 2577) pk2577.result = true := by decide +kernel
theorem ok2577 : Done EdenMoment.prices 2577 := ⟨Bundle0322.v1,pk2577,check2577⟩

private noncomputable def pk2578 : Packet EdenMoment.prices 2578 Bundle0322.v2 :=
  witness% EdenMoment.prices 2578 Zone322.valid2 Bundle0322.v2
private theorem check2578 : test 2578 Bundle0322.v2 (EdenMoment.prices 2578) pk2578.result = true := by decide +kernel
theorem ok2578 : Done EdenMoment.prices 2578 := ⟨Bundle0322.v2,pk2578,check2578⟩

private noncomputable def pk2579 : Packet EdenMoment.prices 2579 Bundle0322.v3 :=
  witness% EdenMoment.prices 2579 Zone322.valid3 Bundle0322.v3
private theorem check2579 : test 2579 Bundle0322.v3 (EdenMoment.prices 2579) pk2579.result = true := by decide +kernel
theorem ok2579 : Done EdenMoment.prices 2579 := ⟨Bundle0322.v3,pk2579,check2579⟩
theorem ready : Complete prices 2576 2580 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2576) (EdenMoment.single ok2577)) (EdenMoment.merge (EdenMoment.single ok2578) (EdenMoment.single ok2579)))
end TiltSeg0644
#print axioms TiltSeg0644.ready
