import TiltDB
import TiltImport
import Zone0682
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1364

private noncomputable def pk5456 : Packet EdenMoment.prices 5456 Bundle0682.v0 :=
  witness% EdenMoment.prices 5456 Zone682.valid0 Bundle0682.v0
private theorem check5456 : test 5456 Bundle0682.v0 (EdenMoment.prices 5456) pk5456.result = true := by decide +kernel
theorem ok5456 : Done EdenMoment.prices 5456 := ⟨Bundle0682.v0,pk5456,check5456⟩

private noncomputable def pk5457 : Packet EdenMoment.prices 5457 Bundle0682.v1 :=
  witness% EdenMoment.prices 5457 Zone682.valid1 Bundle0682.v1
private theorem check5457 : test 5457 Bundle0682.v1 (EdenMoment.prices 5457) pk5457.result = true := by decide +kernel
theorem ok5457 : Done EdenMoment.prices 5457 := ⟨Bundle0682.v1,pk5457,check5457⟩

private noncomputable def pk5458 : Packet EdenMoment.prices 5458 Bundle0682.v2 :=
  witness% EdenMoment.prices 5458 Zone682.valid2 Bundle0682.v2
private theorem check5458 : test 5458 Bundle0682.v2 (EdenMoment.prices 5458) pk5458.result = true := by decide +kernel
theorem ok5458 : Done EdenMoment.prices 5458 := ⟨Bundle0682.v2,pk5458,check5458⟩

private noncomputable def pk5459 : Packet EdenMoment.prices 5459 Bundle0682.v3 :=
  witness% EdenMoment.prices 5459 Zone682.valid3 Bundle0682.v3
private theorem check5459 : test 5459 Bundle0682.v3 (EdenMoment.prices 5459) pk5459.result = true := by decide +kernel
theorem ok5459 : Done EdenMoment.prices 5459 := ⟨Bundle0682.v3,pk5459,check5459⟩
theorem ready : Complete prices 5456 5460 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5456) (EdenMoment.single ok5457)) (EdenMoment.merge (EdenMoment.single ok5458) (EdenMoment.single ok5459)))
end TiltSeg1364
#print axioms TiltSeg1364.ready
