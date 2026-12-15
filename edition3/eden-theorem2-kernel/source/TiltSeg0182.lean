import TiltDB
import TiltImport
import Zone0091
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0182

private noncomputable def pk728 : Packet EdenMoment.prices 728 Bundle0091.v0 :=
  witness% EdenMoment.prices 728 Zone91.valid0 Bundle0091.v0
private theorem check728 : test 728 Bundle0091.v0 (EdenMoment.prices 728) pk728.result = true := by decide +kernel
theorem ok728 : Done EdenMoment.prices 728 := ⟨Bundle0091.v0,pk728,check728⟩

private noncomputable def pk729 : Packet EdenMoment.prices 729 Bundle0091.v1 :=
  witness% EdenMoment.prices 729 Zone91.valid1 Bundle0091.v1
private theorem check729 : test 729 Bundle0091.v1 (EdenMoment.prices 729) pk729.result = true := by decide +kernel
theorem ok729 : Done EdenMoment.prices 729 := ⟨Bundle0091.v1,pk729,check729⟩

private noncomputable def pk730 : Packet EdenMoment.prices 730 Bundle0091.v2 :=
  witness% EdenMoment.prices 730 Zone91.valid2 Bundle0091.v2
private theorem check730 : test 730 Bundle0091.v2 (EdenMoment.prices 730) pk730.result = true := by decide +kernel
theorem ok730 : Done EdenMoment.prices 730 := ⟨Bundle0091.v2,pk730,check730⟩

private noncomputable def pk731 : Packet EdenMoment.prices 731 Bundle0091.v3 :=
  witness% EdenMoment.prices 731 Zone91.valid3 Bundle0091.v3
private theorem check731 : test 731 Bundle0091.v3 (EdenMoment.prices 731) pk731.result = true := by decide +kernel
theorem ok731 : Done EdenMoment.prices 731 := ⟨Bundle0091.v3,pk731,check731⟩
theorem ready : Complete prices 728 732 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok728) (EdenMoment.single ok729)) (EdenMoment.merge (EdenMoment.single ok730) (EdenMoment.single ok731)))
end TiltSeg0182
#print axioms TiltSeg0182.ready
