import TiltDB
import TiltImport
import Zone0216
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0432

private noncomputable def pk1728 : Packet EdenMoment.prices 1728 Bundle0216.v0 :=
  witness% EdenMoment.prices 1728 Zone216.valid0 Bundle0216.v0
private theorem check1728 : test 1728 Bundle0216.v0 (EdenMoment.prices 1728) pk1728.result = true := by decide +kernel
theorem ok1728 : Done EdenMoment.prices 1728 := ⟨Bundle0216.v0,pk1728,check1728⟩

private noncomputable def pk1729 : Packet EdenMoment.prices 1729 Bundle0216.v1 :=
  witness% EdenMoment.prices 1729 Zone216.valid1 Bundle0216.v1
private theorem check1729 : test 1729 Bundle0216.v1 (EdenMoment.prices 1729) pk1729.result = true := by decide +kernel
theorem ok1729 : Done EdenMoment.prices 1729 := ⟨Bundle0216.v1,pk1729,check1729⟩

private noncomputable def pk1730 : Packet EdenMoment.prices 1730 Bundle0216.v2 :=
  witness% EdenMoment.prices 1730 Zone216.valid2 Bundle0216.v2
private theorem check1730 : test 1730 Bundle0216.v2 (EdenMoment.prices 1730) pk1730.result = true := by decide +kernel
theorem ok1730 : Done EdenMoment.prices 1730 := ⟨Bundle0216.v2,pk1730,check1730⟩

private noncomputable def pk1731 : Packet EdenMoment.prices 1731 Bundle0216.v3 :=
  witness% EdenMoment.prices 1731 Zone216.valid3 Bundle0216.v3
private theorem check1731 : test 1731 Bundle0216.v3 (EdenMoment.prices 1731) pk1731.result = true := by decide +kernel
theorem ok1731 : Done EdenMoment.prices 1731 := ⟨Bundle0216.v3,pk1731,check1731⟩
theorem ready : Complete prices 1728 1732 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1728) (EdenMoment.single ok1729)) (EdenMoment.merge (EdenMoment.single ok1730) (EdenMoment.single ok1731)))
end TiltSeg0432
#print axioms TiltSeg0432.ready
