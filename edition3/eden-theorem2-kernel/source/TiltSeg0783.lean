import TiltDB
import TiltImport
import Zone0391
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0783

private noncomputable def pk3132 : Packet EdenMoment.prices 3132 Bundle0391.v4 :=
  witness% EdenMoment.prices 3132 Zone391.valid4 Bundle0391.v4
private theorem check3132 : test 3132 Bundle0391.v4 (EdenMoment.prices 3132) pk3132.result = true := by decide +kernel
theorem ok3132 : Done EdenMoment.prices 3132 := ⟨Bundle0391.v4,pk3132,check3132⟩

private noncomputable def pk3133 : Packet EdenMoment.prices 3133 Bundle0391.v5 :=
  witness% EdenMoment.prices 3133 Zone391.valid5 Bundle0391.v5
private theorem check3133 : test 3133 Bundle0391.v5 (EdenMoment.prices 3133) pk3133.result = true := by decide +kernel
theorem ok3133 : Done EdenMoment.prices 3133 := ⟨Bundle0391.v5,pk3133,check3133⟩

private noncomputable def pk3134 : Packet EdenMoment.prices 3134 Bundle0391.v6 :=
  witness% EdenMoment.prices 3134 Zone391.valid6 Bundle0391.v6
private theorem check3134 : test 3134 Bundle0391.v6 (EdenMoment.prices 3134) pk3134.result = true := by decide +kernel
theorem ok3134 : Done EdenMoment.prices 3134 := ⟨Bundle0391.v6,pk3134,check3134⟩

private noncomputable def pk3135 : Packet EdenMoment.prices 3135 Bundle0391.v7 :=
  witness% EdenMoment.prices 3135 Zone391.valid7 Bundle0391.v7
private theorem check3135 : test 3135 Bundle0391.v7 (EdenMoment.prices 3135) pk3135.result = true := by decide +kernel
theorem ok3135 : Done EdenMoment.prices 3135 := ⟨Bundle0391.v7,pk3135,check3135⟩
theorem ready : Complete prices 3132 3136 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3132) (EdenMoment.single ok3133)) (EdenMoment.merge (EdenMoment.single ok3134) (EdenMoment.single ok3135)))
end TiltSeg0783
#print axioms TiltSeg0783.ready
