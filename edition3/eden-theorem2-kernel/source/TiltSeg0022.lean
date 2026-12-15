import TiltDB
import TiltImport
import Zone0011
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0022

private noncomputable def pk88 : Packet EdenMoment.prices 88 Bundle0011.v0 :=
  witness% EdenMoment.prices 88 Zone11.valid0 Bundle0011.v0
private theorem check88 : test 88 Bundle0011.v0 (EdenMoment.prices 88) pk88.result = true := by decide +kernel
theorem ok88 : Done EdenMoment.prices 88 := ⟨Bundle0011.v0,pk88,check88⟩

private noncomputable def pk89 : Packet EdenMoment.prices 89 Bundle0011.v1 :=
  witness% EdenMoment.prices 89 Zone11.valid1 Bundle0011.v1
private theorem check89 : test 89 Bundle0011.v1 (EdenMoment.prices 89) pk89.result = true := by decide +kernel
theorem ok89 : Done EdenMoment.prices 89 := ⟨Bundle0011.v1,pk89,check89⟩

private noncomputable def pk90 : Packet EdenMoment.prices 90 Bundle0011.v2 :=
  witness% EdenMoment.prices 90 Zone11.valid2 Bundle0011.v2
private theorem check90 : test 90 Bundle0011.v2 (EdenMoment.prices 90) pk90.result = true := by decide +kernel
theorem ok90 : Done EdenMoment.prices 90 := ⟨Bundle0011.v2,pk90,check90⟩

private noncomputable def pk91 : Packet EdenMoment.prices 91 Bundle0011.v3 :=
  witness% EdenMoment.prices 91 Zone11.valid3 Bundle0011.v3
private theorem check91 : test 91 Bundle0011.v3 (EdenMoment.prices 91) pk91.result = true := by decide +kernel
theorem ok91 : Done EdenMoment.prices 91 := ⟨Bundle0011.v3,pk91,check91⟩
theorem ready : Complete prices 88 92 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok88) (EdenMoment.single ok89)) (EdenMoment.merge (EdenMoment.single ok90) (EdenMoment.single ok91)))
end TiltSeg0022
#print axioms TiltSeg0022.ready
