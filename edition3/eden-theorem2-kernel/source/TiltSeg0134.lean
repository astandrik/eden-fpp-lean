import TiltDB
import TiltImport
import Zone0067
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0134

private noncomputable def pk536 : Packet EdenMoment.prices 536 Bundle0067.v0 :=
  witness% EdenMoment.prices 536 Zone67.valid0 Bundle0067.v0
private theorem check536 : test 536 Bundle0067.v0 (EdenMoment.prices 536) pk536.result = true := by decide +kernel
theorem ok536 : Done EdenMoment.prices 536 := ⟨Bundle0067.v0,pk536,check536⟩

private noncomputable def pk537 : Packet EdenMoment.prices 537 Bundle0067.v1 :=
  witness% EdenMoment.prices 537 Zone67.valid1 Bundle0067.v1
private theorem check537 : test 537 Bundle0067.v1 (EdenMoment.prices 537) pk537.result = true := by decide +kernel
theorem ok537 : Done EdenMoment.prices 537 := ⟨Bundle0067.v1,pk537,check537⟩

private noncomputable def pk538 : Packet EdenMoment.prices 538 Bundle0067.v2 :=
  witness% EdenMoment.prices 538 Zone67.valid2 Bundle0067.v2
private theorem check538 : test 538 Bundle0067.v2 (EdenMoment.prices 538) pk538.result = true := by decide +kernel
theorem ok538 : Done EdenMoment.prices 538 := ⟨Bundle0067.v2,pk538,check538⟩

private noncomputable def pk539 : Packet EdenMoment.prices 539 Bundle0067.v3 :=
  witness% EdenMoment.prices 539 Zone67.valid3 Bundle0067.v3
private theorem check539 : test 539 Bundle0067.v3 (EdenMoment.prices 539) pk539.result = true := by decide +kernel
theorem ok539 : Done EdenMoment.prices 539 := ⟨Bundle0067.v3,pk539,check539⟩
theorem ready : Complete prices 536 540 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok536) (EdenMoment.single ok537)) (EdenMoment.merge (EdenMoment.single ok538) (EdenMoment.single ok539)))
end TiltSeg0134
#print axioms TiltSeg0134.ready
