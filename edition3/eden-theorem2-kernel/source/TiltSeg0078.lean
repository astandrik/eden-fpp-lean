import TiltDB
import TiltImport
import Zone0039
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0078

private noncomputable def pk312 : Packet EdenMoment.prices 312 Bundle0039.v0 :=
  witness% EdenMoment.prices 312 Zone39.valid0 Bundle0039.v0
private theorem check312 : test 312 Bundle0039.v0 (EdenMoment.prices 312) pk312.result = true := by decide +kernel
theorem ok312 : Done EdenMoment.prices 312 := ⟨Bundle0039.v0,pk312,check312⟩

private noncomputable def pk313 : Packet EdenMoment.prices 313 Bundle0039.v1 :=
  witness% EdenMoment.prices 313 Zone39.valid1 Bundle0039.v1
private theorem check313 : test 313 Bundle0039.v1 (EdenMoment.prices 313) pk313.result = true := by decide +kernel
theorem ok313 : Done EdenMoment.prices 313 := ⟨Bundle0039.v1,pk313,check313⟩

private noncomputable def pk314 : Packet EdenMoment.prices 314 Bundle0039.v2 :=
  witness% EdenMoment.prices 314 Zone39.valid2 Bundle0039.v2
private theorem check314 : test 314 Bundle0039.v2 (EdenMoment.prices 314) pk314.result = true := by decide +kernel
theorem ok314 : Done EdenMoment.prices 314 := ⟨Bundle0039.v2,pk314,check314⟩

private noncomputable def pk315 : Packet EdenMoment.prices 315 Bundle0039.v3 :=
  witness% EdenMoment.prices 315 Zone39.valid3 Bundle0039.v3
private theorem check315 : test 315 Bundle0039.v3 (EdenMoment.prices 315) pk315.result = true := by decide +kernel
theorem ok315 : Done EdenMoment.prices 315 := ⟨Bundle0039.v3,pk315,check315⟩
theorem ready : Complete prices 312 316 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok312) (EdenMoment.single ok313)) (EdenMoment.merge (EdenMoment.single ok314) (EdenMoment.single ok315)))
end TiltSeg0078
#print axioms TiltSeg0078.ready
