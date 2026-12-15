import TiltDB
import TiltImport
import Zone0301
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0602

private noncomputable def pk2408 : Packet EdenMoment.prices 2408 Bundle0301.v0 :=
  witness% EdenMoment.prices 2408 Zone301.valid0 Bundle0301.v0
private theorem check2408 : test 2408 Bundle0301.v0 (EdenMoment.prices 2408) pk2408.result = true := by decide +kernel
theorem ok2408 : Done EdenMoment.prices 2408 := ⟨Bundle0301.v0,pk2408,check2408⟩

private noncomputable def pk2409 : Packet EdenMoment.prices 2409 Bundle0301.v1 :=
  witness% EdenMoment.prices 2409 Zone301.valid1 Bundle0301.v1
private theorem check2409 : test 2409 Bundle0301.v1 (EdenMoment.prices 2409) pk2409.result = true := by decide +kernel
theorem ok2409 : Done EdenMoment.prices 2409 := ⟨Bundle0301.v1,pk2409,check2409⟩

private noncomputable def pk2410 : Packet EdenMoment.prices 2410 Bundle0301.v2 :=
  witness% EdenMoment.prices 2410 Zone301.valid2 Bundle0301.v2
private theorem check2410 : test 2410 Bundle0301.v2 (EdenMoment.prices 2410) pk2410.result = true := by decide +kernel
theorem ok2410 : Done EdenMoment.prices 2410 := ⟨Bundle0301.v2,pk2410,check2410⟩

private noncomputable def pk2411 : Packet EdenMoment.prices 2411 Bundle0301.v3 :=
  witness% EdenMoment.prices 2411 Zone301.valid3 Bundle0301.v3
private theorem check2411 : test 2411 Bundle0301.v3 (EdenMoment.prices 2411) pk2411.result = true := by decide +kernel
theorem ok2411 : Done EdenMoment.prices 2411 := ⟨Bundle0301.v3,pk2411,check2411⟩
theorem ready : Complete prices 2408 2412 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2408) (EdenMoment.single ok2409)) (EdenMoment.merge (EdenMoment.single ok2410) (EdenMoment.single ok2411)))
end TiltSeg0602
#print axioms TiltSeg0602.ready
