import TiltDB
import TiltImport
import Zone0390
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0781

private noncomputable def pk3124 : Packet EdenMoment.prices 3124 Bundle0390.v4 :=
  witness% EdenMoment.prices 3124 Zone390.valid4 Bundle0390.v4
private theorem check3124 : test 3124 Bundle0390.v4 (EdenMoment.prices 3124) pk3124.result = true := by decide +kernel
theorem ok3124 : Done EdenMoment.prices 3124 := ⟨Bundle0390.v4,pk3124,check3124⟩

private noncomputable def pk3125 : Packet EdenMoment.prices 3125 Bundle0390.v5 :=
  witness% EdenMoment.prices 3125 Zone390.valid5 Bundle0390.v5
private theorem check3125 : test 3125 Bundle0390.v5 (EdenMoment.prices 3125) pk3125.result = true := by decide +kernel
theorem ok3125 : Done EdenMoment.prices 3125 := ⟨Bundle0390.v5,pk3125,check3125⟩

private noncomputable def pk3126 : Packet EdenMoment.prices 3126 Bundle0390.v6 :=
  witness% EdenMoment.prices 3126 Zone390.valid6 Bundle0390.v6
private theorem check3126 : test 3126 Bundle0390.v6 (EdenMoment.prices 3126) pk3126.result = true := by decide +kernel
theorem ok3126 : Done EdenMoment.prices 3126 := ⟨Bundle0390.v6,pk3126,check3126⟩

private noncomputable def pk3127 : Packet EdenMoment.prices 3127 Bundle0390.v7 :=
  witness% EdenMoment.prices 3127 Zone390.valid7 Bundle0390.v7
private theorem check3127 : test 3127 Bundle0390.v7 (EdenMoment.prices 3127) pk3127.result = true := by decide +kernel
theorem ok3127 : Done EdenMoment.prices 3127 := ⟨Bundle0390.v7,pk3127,check3127⟩
theorem ready : Complete prices 3124 3128 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3124) (EdenMoment.single ok3125)) (EdenMoment.merge (EdenMoment.single ok3126) (EdenMoment.single ok3127)))
end TiltSeg0781
#print axioms TiltSeg0781.ready
