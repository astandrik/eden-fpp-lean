import TiltDB
import TiltImport
import Zone0807
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1614

private noncomputable def pk6456 : Packet EdenMoment.prices 6456 Bundle0807.v0 :=
  witness% EdenMoment.prices 6456 Zone807.valid0 Bundle0807.v0
private theorem check6456 : test 6456 Bundle0807.v0 (EdenMoment.prices 6456) pk6456.result = true := by decide +kernel
theorem ok6456 : Done EdenMoment.prices 6456 := ⟨Bundle0807.v0,pk6456,check6456⟩

private noncomputable def pk6457 : Packet EdenMoment.prices 6457 Bundle0807.v1 :=
  witness% EdenMoment.prices 6457 Zone807.valid1 Bundle0807.v1
private theorem check6457 : test 6457 Bundle0807.v1 (EdenMoment.prices 6457) pk6457.result = true := by decide +kernel
theorem ok6457 : Done EdenMoment.prices 6457 := ⟨Bundle0807.v1,pk6457,check6457⟩

private noncomputable def pk6458 : Packet EdenMoment.prices 6458 Bundle0807.v2 :=
  witness% EdenMoment.prices 6458 Zone807.valid2 Bundle0807.v2
private theorem check6458 : test 6458 Bundle0807.v2 (EdenMoment.prices 6458) pk6458.result = true := by decide +kernel
theorem ok6458 : Done EdenMoment.prices 6458 := ⟨Bundle0807.v2,pk6458,check6458⟩

private noncomputable def pk6459 : Packet EdenMoment.prices 6459 Bundle0807.v3 :=
  witness% EdenMoment.prices 6459 Zone807.valid3 Bundle0807.v3
private theorem check6459 : test 6459 Bundle0807.v3 (EdenMoment.prices 6459) pk6459.result = true := by decide +kernel
theorem ok6459 : Done EdenMoment.prices 6459 := ⟨Bundle0807.v3,pk6459,check6459⟩
theorem ready : Complete prices 6456 6460 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6456) (EdenMoment.single ok6457)) (EdenMoment.merge (EdenMoment.single ok6458) (EdenMoment.single ok6459)))
end TiltSeg1614
#print axioms TiltSeg1614.ready
