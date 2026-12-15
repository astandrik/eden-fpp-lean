import TiltDB
import TiltImport
import Zone0075
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0150

private noncomputable def pk600 : Packet EdenMoment.prices 600 Bundle0075.v0 :=
  witness% EdenMoment.prices 600 Zone75.valid0 Bundle0075.v0
private theorem check600 : test 600 Bundle0075.v0 (EdenMoment.prices 600) pk600.result = true := by decide +kernel
theorem ok600 : Done EdenMoment.prices 600 := ⟨Bundle0075.v0,pk600,check600⟩

private noncomputable def pk601 : Packet EdenMoment.prices 601 Bundle0075.v1 :=
  witness% EdenMoment.prices 601 Zone75.valid1 Bundle0075.v1
private theorem check601 : test 601 Bundle0075.v1 (EdenMoment.prices 601) pk601.result = true := by decide +kernel
theorem ok601 : Done EdenMoment.prices 601 := ⟨Bundle0075.v1,pk601,check601⟩

private noncomputable def pk602 : Packet EdenMoment.prices 602 Bundle0075.v2 :=
  witness% EdenMoment.prices 602 Zone75.valid2 Bundle0075.v2
private theorem check602 : test 602 Bundle0075.v2 (EdenMoment.prices 602) pk602.result = true := by decide +kernel
theorem ok602 : Done EdenMoment.prices 602 := ⟨Bundle0075.v2,pk602,check602⟩

private noncomputable def pk603 : Packet EdenMoment.prices 603 Bundle0075.v3 :=
  witness% EdenMoment.prices 603 Zone75.valid3 Bundle0075.v3
private theorem check603 : test 603 Bundle0075.v3 (EdenMoment.prices 603) pk603.result = true := by decide +kernel
theorem ok603 : Done EdenMoment.prices 603 := ⟨Bundle0075.v3,pk603,check603⟩
theorem ready : Complete prices 600 604 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok600) (EdenMoment.single ok601)) (EdenMoment.merge (EdenMoment.single ok602) (EdenMoment.single ok603)))
end TiltSeg0150
#print axioms TiltSeg0150.ready
