import TiltDB
import TiltImport
import Zone0591
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1182

private noncomputable def pk4728 : Packet EdenMoment.prices 4728 Bundle0591.v0 :=
  witness% EdenMoment.prices 4728 Zone591.valid0 Bundle0591.v0
private theorem check4728 : test 4728 Bundle0591.v0 (EdenMoment.prices 4728) pk4728.result = true := by decide +kernel
theorem ok4728 : Done EdenMoment.prices 4728 := ⟨Bundle0591.v0,pk4728,check4728⟩

private noncomputable def pk4729 : Packet EdenMoment.prices 4729 Bundle0591.v1 :=
  witness% EdenMoment.prices 4729 Zone591.valid1 Bundle0591.v1
private theorem check4729 : test 4729 Bundle0591.v1 (EdenMoment.prices 4729) pk4729.result = true := by decide +kernel
theorem ok4729 : Done EdenMoment.prices 4729 := ⟨Bundle0591.v1,pk4729,check4729⟩

private noncomputable def pk4730 : Packet EdenMoment.prices 4730 Bundle0591.v2 :=
  witness% EdenMoment.prices 4730 Zone591.valid2 Bundle0591.v2
private theorem check4730 : test 4730 Bundle0591.v2 (EdenMoment.prices 4730) pk4730.result = true := by decide +kernel
theorem ok4730 : Done EdenMoment.prices 4730 := ⟨Bundle0591.v2,pk4730,check4730⟩

private noncomputable def pk4731 : Packet EdenMoment.prices 4731 Bundle0591.v3 :=
  witness% EdenMoment.prices 4731 Zone591.valid3 Bundle0591.v3
private theorem check4731 : test 4731 Bundle0591.v3 (EdenMoment.prices 4731) pk4731.result = true := by decide +kernel
theorem ok4731 : Done EdenMoment.prices 4731 := ⟨Bundle0591.v3,pk4731,check4731⟩
theorem ready : Complete prices 4728 4732 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4728) (EdenMoment.single ok4729)) (EdenMoment.merge (EdenMoment.single ok4730) (EdenMoment.single ok4731)))
end TiltSeg1182
#print axioms TiltSeg1182.ready
