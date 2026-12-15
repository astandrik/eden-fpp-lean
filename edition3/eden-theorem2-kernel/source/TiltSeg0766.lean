import TiltDB
import TiltImport
import Zone0383
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0766

private noncomputable def pk3064 : Packet EdenMoment.prices 3064 Bundle0383.v0 :=
  witness% EdenMoment.prices 3064 Zone383.valid0 Bundle0383.v0
private theorem check3064 : test 3064 Bundle0383.v0 (EdenMoment.prices 3064) pk3064.result = true := by decide +kernel
theorem ok3064 : Done EdenMoment.prices 3064 := ⟨Bundle0383.v0,pk3064,check3064⟩

private noncomputable def pk3065 : Packet EdenMoment.prices 3065 Bundle0383.v1 :=
  witness% EdenMoment.prices 3065 Zone383.valid1 Bundle0383.v1
private theorem check3065 : test 3065 Bundle0383.v1 (EdenMoment.prices 3065) pk3065.result = true := by decide +kernel
theorem ok3065 : Done EdenMoment.prices 3065 := ⟨Bundle0383.v1,pk3065,check3065⟩

private noncomputable def pk3066 : Packet EdenMoment.prices 3066 Bundle0383.v2 :=
  witness% EdenMoment.prices 3066 Zone383.valid2 Bundle0383.v2
private theorem check3066 : test 3066 Bundle0383.v2 (EdenMoment.prices 3066) pk3066.result = true := by decide +kernel
theorem ok3066 : Done EdenMoment.prices 3066 := ⟨Bundle0383.v2,pk3066,check3066⟩

private noncomputable def pk3067 : Packet EdenMoment.prices 3067 Bundle0383.v3 :=
  witness% EdenMoment.prices 3067 Zone383.valid3 Bundle0383.v3
private theorem check3067 : test 3067 Bundle0383.v3 (EdenMoment.prices 3067) pk3067.result = true := by decide +kernel
theorem ok3067 : Done EdenMoment.prices 3067 := ⟨Bundle0383.v3,pk3067,check3067⟩
theorem ready : Complete prices 3064 3068 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3064) (EdenMoment.single ok3065)) (EdenMoment.merge (EdenMoment.single ok3066) (EdenMoment.single ok3067)))
end TiltSeg0766
#print axioms TiltSeg0766.ready
