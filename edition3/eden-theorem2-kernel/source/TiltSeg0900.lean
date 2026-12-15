import TiltDB
import TiltImport
import Zone0450
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0900

private noncomputable def pk3600 : Packet EdenMoment.prices 3600 Bundle0450.v0 :=
  witness% EdenMoment.prices 3600 Zone450.valid0 Bundle0450.v0
private theorem check3600 : test 3600 Bundle0450.v0 (EdenMoment.prices 3600) pk3600.result = true := by decide +kernel
theorem ok3600 : Done EdenMoment.prices 3600 := ⟨Bundle0450.v0,pk3600,check3600⟩

private noncomputable def pk3601 : Packet EdenMoment.prices 3601 Bundle0450.v1 :=
  witness% EdenMoment.prices 3601 Zone450.valid1 Bundle0450.v1
private theorem check3601 : test 3601 Bundle0450.v1 (EdenMoment.prices 3601) pk3601.result = true := by decide +kernel
theorem ok3601 : Done EdenMoment.prices 3601 := ⟨Bundle0450.v1,pk3601,check3601⟩

private noncomputable def pk3602 : Packet EdenMoment.prices 3602 Bundle0450.v2 :=
  witness% EdenMoment.prices 3602 Zone450.valid2 Bundle0450.v2
private theorem check3602 : test 3602 Bundle0450.v2 (EdenMoment.prices 3602) pk3602.result = true := by decide +kernel
theorem ok3602 : Done EdenMoment.prices 3602 := ⟨Bundle0450.v2,pk3602,check3602⟩

private noncomputable def pk3603 : Packet EdenMoment.prices 3603 Bundle0450.v3 :=
  witness% EdenMoment.prices 3603 Zone450.valid3 Bundle0450.v3
private theorem check3603 : test 3603 Bundle0450.v3 (EdenMoment.prices 3603) pk3603.result = true := by decide +kernel
theorem ok3603 : Done EdenMoment.prices 3603 := ⟨Bundle0450.v3,pk3603,check3603⟩
theorem ready : Complete prices 3600 3604 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3600) (EdenMoment.single ok3601)) (EdenMoment.merge (EdenMoment.single ok3602) (EdenMoment.single ok3603)))
end TiltSeg0900
#print axioms TiltSeg0900.ready
