import TiltDB
import TiltImport
import Zone0463
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0926

private noncomputable def pk3704 : Packet EdenMoment.prices 3704 Bundle0463.v0 :=
  witness% EdenMoment.prices 3704 Zone463.valid0 Bundle0463.v0
private theorem check3704 : test 3704 Bundle0463.v0 (EdenMoment.prices 3704) pk3704.result = true := by decide +kernel
theorem ok3704 : Done EdenMoment.prices 3704 := ⟨Bundle0463.v0,pk3704,check3704⟩

private noncomputable def pk3705 : Packet EdenMoment.prices 3705 Bundle0463.v1 :=
  witness% EdenMoment.prices 3705 Zone463.valid1 Bundle0463.v1
private theorem check3705 : test 3705 Bundle0463.v1 (EdenMoment.prices 3705) pk3705.result = true := by decide +kernel
theorem ok3705 : Done EdenMoment.prices 3705 := ⟨Bundle0463.v1,pk3705,check3705⟩

private noncomputable def pk3706 : Packet EdenMoment.prices 3706 Bundle0463.v2 :=
  witness% EdenMoment.prices 3706 Zone463.valid2 Bundle0463.v2
private theorem check3706 : test 3706 Bundle0463.v2 (EdenMoment.prices 3706) pk3706.result = true := by decide +kernel
theorem ok3706 : Done EdenMoment.prices 3706 := ⟨Bundle0463.v2,pk3706,check3706⟩

private noncomputable def pk3707 : Packet EdenMoment.prices 3707 Bundle0463.v3 :=
  witness% EdenMoment.prices 3707 Zone463.valid3 Bundle0463.v3
private theorem check3707 : test 3707 Bundle0463.v3 (EdenMoment.prices 3707) pk3707.result = true := by decide +kernel
theorem ok3707 : Done EdenMoment.prices 3707 := ⟨Bundle0463.v3,pk3707,check3707⟩
theorem ready : Complete prices 3704 3708 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3704) (EdenMoment.single ok3705)) (EdenMoment.merge (EdenMoment.single ok3706) (EdenMoment.single ok3707)))
end TiltSeg0926
#print axioms TiltSeg0926.ready
