import TiltDB
import TiltImport
import Zone0051
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0102

private noncomputable def pk408 : Packet EdenMoment.prices 408 Bundle0051.v0 :=
  witness% EdenMoment.prices 408 Zone51.valid0 Bundle0051.v0
private theorem check408 : test 408 Bundle0051.v0 (EdenMoment.prices 408) pk408.result = true := by decide +kernel
theorem ok408 : Done EdenMoment.prices 408 := ⟨Bundle0051.v0,pk408,check408⟩

private noncomputable def pk409 : Packet EdenMoment.prices 409 Bundle0051.v1 :=
  witness% EdenMoment.prices 409 Zone51.valid1 Bundle0051.v1
private theorem check409 : test 409 Bundle0051.v1 (EdenMoment.prices 409) pk409.result = true := by decide +kernel
theorem ok409 : Done EdenMoment.prices 409 := ⟨Bundle0051.v1,pk409,check409⟩

private noncomputable def pk410 : Packet EdenMoment.prices 410 Bundle0051.v2 :=
  witness% EdenMoment.prices 410 Zone51.valid2 Bundle0051.v2
private theorem check410 : test 410 Bundle0051.v2 (EdenMoment.prices 410) pk410.result = true := by decide +kernel
theorem ok410 : Done EdenMoment.prices 410 := ⟨Bundle0051.v2,pk410,check410⟩

private noncomputable def pk411 : Packet EdenMoment.prices 411 Bundle0051.v3 :=
  witness% EdenMoment.prices 411 Zone51.valid3 Bundle0051.v3
private theorem check411 : test 411 Bundle0051.v3 (EdenMoment.prices 411) pk411.result = true := by decide +kernel
theorem ok411 : Done EdenMoment.prices 411 := ⟨Bundle0051.v3,pk411,check411⟩
theorem ready : Complete prices 408 412 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok408) (EdenMoment.single ok409)) (EdenMoment.merge (EdenMoment.single ok410) (EdenMoment.single ok411)))
end TiltSeg0102
#print axioms TiltSeg0102.ready
