import TiltDB
import TiltImport
import Zone0551
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1102

private noncomputable def pk4408 : Packet EdenMoment.prices 4408 Bundle0551.v0 :=
  witness% EdenMoment.prices 4408 Zone551.valid0 Bundle0551.v0
private theorem check4408 : test 4408 Bundle0551.v0 (EdenMoment.prices 4408) pk4408.result = true := by decide +kernel
theorem ok4408 : Done EdenMoment.prices 4408 := ⟨Bundle0551.v0,pk4408,check4408⟩

private noncomputable def pk4409 : Packet EdenMoment.prices 4409 Bundle0551.v1 :=
  witness% EdenMoment.prices 4409 Zone551.valid1 Bundle0551.v1
private theorem check4409 : test 4409 Bundle0551.v1 (EdenMoment.prices 4409) pk4409.result = true := by decide +kernel
theorem ok4409 : Done EdenMoment.prices 4409 := ⟨Bundle0551.v1,pk4409,check4409⟩

private noncomputable def pk4410 : Packet EdenMoment.prices 4410 Bundle0551.v2 :=
  witness% EdenMoment.prices 4410 Zone551.valid2 Bundle0551.v2
private theorem check4410 : test 4410 Bundle0551.v2 (EdenMoment.prices 4410) pk4410.result = true := by decide +kernel
theorem ok4410 : Done EdenMoment.prices 4410 := ⟨Bundle0551.v2,pk4410,check4410⟩

private noncomputable def pk4411 : Packet EdenMoment.prices 4411 Bundle0551.v3 :=
  witness% EdenMoment.prices 4411 Zone551.valid3 Bundle0551.v3
private theorem check4411 : test 4411 Bundle0551.v3 (EdenMoment.prices 4411) pk4411.result = true := by decide +kernel
theorem ok4411 : Done EdenMoment.prices 4411 := ⟨Bundle0551.v3,pk4411,check4411⟩
theorem ready : Complete prices 4408 4412 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4408) (EdenMoment.single ok4409)) (EdenMoment.merge (EdenMoment.single ok4410) (EdenMoment.single ok4411)))
end TiltSeg1102
#print axioms TiltSeg1102.ready
