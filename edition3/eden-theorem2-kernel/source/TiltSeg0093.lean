import TiltDB
import TiltImport
import Zone0046
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0093

private noncomputable def pk372 : Packet EdenMoment.prices 372 Bundle0046.v4 :=
  witness% EdenMoment.prices 372 Zone46.valid4 Bundle0046.v4
private theorem check372 : test 372 Bundle0046.v4 (EdenMoment.prices 372) pk372.result = true := by decide +kernel
theorem ok372 : Done EdenMoment.prices 372 := ⟨Bundle0046.v4,pk372,check372⟩

private noncomputable def pk373 : Packet EdenMoment.prices 373 Bundle0046.v5 :=
  witness% EdenMoment.prices 373 Zone46.valid5 Bundle0046.v5
private theorem check373 : test 373 Bundle0046.v5 (EdenMoment.prices 373) pk373.result = true := by decide +kernel
theorem ok373 : Done EdenMoment.prices 373 := ⟨Bundle0046.v5,pk373,check373⟩

private noncomputable def pk374 : Packet EdenMoment.prices 374 Bundle0046.v6 :=
  witness% EdenMoment.prices 374 Zone46.valid6 Bundle0046.v6
private theorem check374 : test 374 Bundle0046.v6 (EdenMoment.prices 374) pk374.result = true := by decide +kernel
theorem ok374 : Done EdenMoment.prices 374 := ⟨Bundle0046.v6,pk374,check374⟩

private noncomputable def pk375 : Packet EdenMoment.prices 375 Bundle0046.v7 :=
  witness% EdenMoment.prices 375 Zone46.valid7 Bundle0046.v7
private theorem check375 : test 375 Bundle0046.v7 (EdenMoment.prices 375) pk375.result = true := by decide +kernel
theorem ok375 : Done EdenMoment.prices 375 := ⟨Bundle0046.v7,pk375,check375⟩
theorem ready : Complete prices 372 376 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok372) (EdenMoment.single ok373)) (EdenMoment.merge (EdenMoment.single ok374) (EdenMoment.single ok375)))
end TiltSeg0093
#print axioms TiltSeg0093.ready
