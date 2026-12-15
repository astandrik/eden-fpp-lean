import TiltDB
import TiltImport
import Zone0050
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0101

private noncomputable def pk404 : Packet EdenMoment.prices 404 Bundle0050.v4 :=
  witness% EdenMoment.prices 404 Zone50.valid4 Bundle0050.v4
private theorem check404 : test 404 Bundle0050.v4 (EdenMoment.prices 404) pk404.result = true := by decide +kernel
theorem ok404 : Done EdenMoment.prices 404 := ⟨Bundle0050.v4,pk404,check404⟩

private noncomputable def pk405 : Packet EdenMoment.prices 405 Bundle0050.v5 :=
  witness% EdenMoment.prices 405 Zone50.valid5 Bundle0050.v5
private theorem check405 : test 405 Bundle0050.v5 (EdenMoment.prices 405) pk405.result = true := by decide +kernel
theorem ok405 : Done EdenMoment.prices 405 := ⟨Bundle0050.v5,pk405,check405⟩

private noncomputable def pk406 : Packet EdenMoment.prices 406 Bundle0050.v6 :=
  witness% EdenMoment.prices 406 Zone50.valid6 Bundle0050.v6
private theorem check406 : test 406 Bundle0050.v6 (EdenMoment.prices 406) pk406.result = true := by decide +kernel
theorem ok406 : Done EdenMoment.prices 406 := ⟨Bundle0050.v6,pk406,check406⟩

private noncomputable def pk407 : Packet EdenMoment.prices 407 Bundle0050.v7 :=
  witness% EdenMoment.prices 407 Zone50.valid7 Bundle0050.v7
private theorem check407 : test 407 Bundle0050.v7 (EdenMoment.prices 407) pk407.result = true := by decide +kernel
theorem ok407 : Done EdenMoment.prices 407 := ⟨Bundle0050.v7,pk407,check407⟩
theorem ready : Complete prices 404 408 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok404) (EdenMoment.single ok405)) (EdenMoment.merge (EdenMoment.single ok406) (EdenMoment.single ok407)))
end TiltSeg0101
#print axioms TiltSeg0101.ready
