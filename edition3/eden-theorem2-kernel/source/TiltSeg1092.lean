import TiltDB
import TiltImport
import Zone0546
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1092

private noncomputable def pk4368 : Packet EdenMoment.prices 4368 Bundle0546.v0 :=
  witness% EdenMoment.prices 4368 Zone546.valid0 Bundle0546.v0
private theorem check4368 : test 4368 Bundle0546.v0 (EdenMoment.prices 4368) pk4368.result = true := by decide +kernel
theorem ok4368 : Done EdenMoment.prices 4368 := ⟨Bundle0546.v0,pk4368,check4368⟩

private noncomputable def pk4369 : Packet EdenMoment.prices 4369 Bundle0546.v1 :=
  witness% EdenMoment.prices 4369 Zone546.valid1 Bundle0546.v1
private theorem check4369 : test 4369 Bundle0546.v1 (EdenMoment.prices 4369) pk4369.result = true := by decide +kernel
theorem ok4369 : Done EdenMoment.prices 4369 := ⟨Bundle0546.v1,pk4369,check4369⟩

private noncomputable def pk4370 : Packet EdenMoment.prices 4370 Bundle0546.v2 :=
  witness% EdenMoment.prices 4370 Zone546.valid2 Bundle0546.v2
private theorem check4370 : test 4370 Bundle0546.v2 (EdenMoment.prices 4370) pk4370.result = true := by decide +kernel
theorem ok4370 : Done EdenMoment.prices 4370 := ⟨Bundle0546.v2,pk4370,check4370⟩

private noncomputable def pk4371 : Packet EdenMoment.prices 4371 Bundle0546.v3 :=
  witness% EdenMoment.prices 4371 Zone546.valid3 Bundle0546.v3
private theorem check4371 : test 4371 Bundle0546.v3 (EdenMoment.prices 4371) pk4371.result = true := by decide +kernel
theorem ok4371 : Done EdenMoment.prices 4371 := ⟨Bundle0546.v3,pk4371,check4371⟩
theorem ready : Complete prices 4368 4372 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4368) (EdenMoment.single ok4369)) (EdenMoment.merge (EdenMoment.single ok4370) (EdenMoment.single ok4371)))
end TiltSeg1092
#print axioms TiltSeg1092.ready
