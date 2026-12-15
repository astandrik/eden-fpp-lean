import TiltDB
import TiltImport
import Zone0104
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0208

private noncomputable def pk832 : Packet EdenMoment.prices 832 Bundle0104.v0 :=
  witness% EdenMoment.prices 832 Zone104.valid0 Bundle0104.v0
private theorem check832 : test 832 Bundle0104.v0 (EdenMoment.prices 832) pk832.result = true := by decide +kernel
theorem ok832 : Done EdenMoment.prices 832 := ⟨Bundle0104.v0,pk832,check832⟩

private noncomputable def pk833 : Packet EdenMoment.prices 833 Bundle0104.v1 :=
  witness% EdenMoment.prices 833 Zone104.valid1 Bundle0104.v1
private theorem check833 : test 833 Bundle0104.v1 (EdenMoment.prices 833) pk833.result = true := by decide +kernel
theorem ok833 : Done EdenMoment.prices 833 := ⟨Bundle0104.v1,pk833,check833⟩

private noncomputable def pk834 : Packet EdenMoment.prices 834 Bundle0104.v2 :=
  witness% EdenMoment.prices 834 Zone104.valid2 Bundle0104.v2
private theorem check834 : test 834 Bundle0104.v2 (EdenMoment.prices 834) pk834.result = true := by decide +kernel
theorem ok834 : Done EdenMoment.prices 834 := ⟨Bundle0104.v2,pk834,check834⟩

private noncomputable def pk835 : Packet EdenMoment.prices 835 Bundle0104.v3 :=
  witness% EdenMoment.prices 835 Zone104.valid3 Bundle0104.v3
private theorem check835 : test 835 Bundle0104.v3 (EdenMoment.prices 835) pk835.result = true := by decide +kernel
theorem ok835 : Done EdenMoment.prices 835 := ⟨Bundle0104.v3,pk835,check835⟩
theorem ready : Complete prices 832 836 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok832) (EdenMoment.single ok833)) (EdenMoment.merge (EdenMoment.single ok834) (EdenMoment.single ok835)))
end TiltSeg0208
#print axioms TiltSeg0208.ready
