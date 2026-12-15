import TiltDB
import TiltImport
import Zone0058
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0116

private noncomputable def pk464 : Packet EdenMoment.prices 464 Bundle0058.v0 :=
  witness% EdenMoment.prices 464 Zone58.valid0 Bundle0058.v0
private theorem check464 : test 464 Bundle0058.v0 (EdenMoment.prices 464) pk464.result = true := by decide +kernel
theorem ok464 : Done EdenMoment.prices 464 := ⟨Bundle0058.v0,pk464,check464⟩

private noncomputable def pk465 : Packet EdenMoment.prices 465 Bundle0058.v1 :=
  witness% EdenMoment.prices 465 Zone58.valid1 Bundle0058.v1
private theorem check465 : test 465 Bundle0058.v1 (EdenMoment.prices 465) pk465.result = true := by decide +kernel
theorem ok465 : Done EdenMoment.prices 465 := ⟨Bundle0058.v1,pk465,check465⟩

private noncomputable def pk466 : Packet EdenMoment.prices 466 Bundle0058.v2 :=
  witness% EdenMoment.prices 466 Zone58.valid2 Bundle0058.v2
private theorem check466 : test 466 Bundle0058.v2 (EdenMoment.prices 466) pk466.result = true := by decide +kernel
theorem ok466 : Done EdenMoment.prices 466 := ⟨Bundle0058.v2,pk466,check466⟩

private noncomputable def pk467 : Packet EdenMoment.prices 467 Bundle0058.v3 :=
  witness% EdenMoment.prices 467 Zone58.valid3 Bundle0058.v3
private theorem check467 : test 467 Bundle0058.v3 (EdenMoment.prices 467) pk467.result = true := by decide +kernel
theorem ok467 : Done EdenMoment.prices 467 := ⟨Bundle0058.v3,pk467,check467⟩
theorem ready : Complete prices 464 468 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok464) (EdenMoment.single ok465)) (EdenMoment.merge (EdenMoment.single ok466) (EdenMoment.single ok467)))
end TiltSeg0116
#print axioms TiltSeg0116.ready
