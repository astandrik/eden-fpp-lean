import TiltDB
import TiltImport
import Zone0088
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0176

private noncomputable def pk704 : Packet EdenMoment.prices 704 Bundle0088.v0 :=
  witness% EdenMoment.prices 704 Zone88.valid0 Bundle0088.v0
private theorem check704 : test 704 Bundle0088.v0 (EdenMoment.prices 704) pk704.result = true := by decide +kernel
theorem ok704 : Done EdenMoment.prices 704 := ⟨Bundle0088.v0,pk704,check704⟩

private noncomputable def pk705 : Packet EdenMoment.prices 705 Bundle0088.v1 :=
  witness% EdenMoment.prices 705 Zone88.valid1 Bundle0088.v1
private theorem check705 : test 705 Bundle0088.v1 (EdenMoment.prices 705) pk705.result = true := by decide +kernel
theorem ok705 : Done EdenMoment.prices 705 := ⟨Bundle0088.v1,pk705,check705⟩

private noncomputable def pk706 : Packet EdenMoment.prices 706 Bundle0088.v2 :=
  witness% EdenMoment.prices 706 Zone88.valid2 Bundle0088.v2
private theorem check706 : test 706 Bundle0088.v2 (EdenMoment.prices 706) pk706.result = true := by decide +kernel
theorem ok706 : Done EdenMoment.prices 706 := ⟨Bundle0088.v2,pk706,check706⟩

private noncomputable def pk707 : Packet EdenMoment.prices 707 Bundle0088.v3 :=
  witness% EdenMoment.prices 707 Zone88.valid3 Bundle0088.v3
private theorem check707 : test 707 Bundle0088.v3 (EdenMoment.prices 707) pk707.result = true := by decide +kernel
theorem ok707 : Done EdenMoment.prices 707 := ⟨Bundle0088.v3,pk707,check707⟩
theorem ready : Complete prices 704 708 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok704) (EdenMoment.single ok705)) (EdenMoment.merge (EdenMoment.single ok706) (EdenMoment.single ok707)))
end TiltSeg0176
#print axioms TiltSeg0176.ready
