import TiltDB
import TiltImport
import Zone0072
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0145

private noncomputable def pk580 : Packet EdenMoment.prices 580 Bundle0072.v4 :=
  witness% EdenMoment.prices 580 Zone72.valid4 Bundle0072.v4
private theorem check580 : test 580 Bundle0072.v4 (EdenMoment.prices 580) pk580.result = true := by decide +kernel
theorem ok580 : Done EdenMoment.prices 580 := ⟨Bundle0072.v4,pk580,check580⟩

private noncomputable def pk581 : Packet EdenMoment.prices 581 Bundle0072.v5 :=
  witness% EdenMoment.prices 581 Zone72.valid5 Bundle0072.v5
private theorem check581 : test 581 Bundle0072.v5 (EdenMoment.prices 581) pk581.result = true := by decide +kernel
theorem ok581 : Done EdenMoment.prices 581 := ⟨Bundle0072.v5,pk581,check581⟩

private noncomputable def pk582 : Packet EdenMoment.prices 582 Bundle0072.v6 :=
  witness% EdenMoment.prices 582 Zone72.valid6 Bundle0072.v6
private theorem check582 : test 582 Bundle0072.v6 (EdenMoment.prices 582) pk582.result = true := by decide +kernel
theorem ok582 : Done EdenMoment.prices 582 := ⟨Bundle0072.v6,pk582,check582⟩

private noncomputable def pk583 : Packet EdenMoment.prices 583 Bundle0072.v7 :=
  witness% EdenMoment.prices 583 Zone72.valid7 Bundle0072.v7
private theorem check583 : test 583 Bundle0072.v7 (EdenMoment.prices 583) pk583.result = true := by decide +kernel
theorem ok583 : Done EdenMoment.prices 583 := ⟨Bundle0072.v7,pk583,check583⟩
theorem ready : Complete prices 580 584 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok580) (EdenMoment.single ok581)) (EdenMoment.merge (EdenMoment.single ok582) (EdenMoment.single ok583)))
end TiltSeg0145
#print axioms TiltSeg0145.ready
