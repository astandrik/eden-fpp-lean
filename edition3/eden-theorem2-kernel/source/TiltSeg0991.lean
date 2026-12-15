import TiltDB
import TiltImport
import Zone0495
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0991

private noncomputable def pk3964 : Packet EdenMoment.prices 3964 Bundle0495.v4 :=
  witness% EdenMoment.prices 3964 Zone495.valid4 Bundle0495.v4
private theorem check3964 : test 3964 Bundle0495.v4 (EdenMoment.prices 3964) pk3964.result = true := by decide +kernel
theorem ok3964 : Done EdenMoment.prices 3964 := ⟨Bundle0495.v4,pk3964,check3964⟩

private noncomputable def pk3965 : Packet EdenMoment.prices 3965 Bundle0495.v5 :=
  witness% EdenMoment.prices 3965 Zone495.valid5 Bundle0495.v5
private theorem check3965 : test 3965 Bundle0495.v5 (EdenMoment.prices 3965) pk3965.result = true := by decide +kernel
theorem ok3965 : Done EdenMoment.prices 3965 := ⟨Bundle0495.v5,pk3965,check3965⟩

private noncomputable def pk3966 : Packet EdenMoment.prices 3966 Bundle0495.v6 :=
  witness% EdenMoment.prices 3966 Zone495.valid6 Bundle0495.v6
private theorem check3966 : test 3966 Bundle0495.v6 (EdenMoment.prices 3966) pk3966.result = true := by decide +kernel
theorem ok3966 : Done EdenMoment.prices 3966 := ⟨Bundle0495.v6,pk3966,check3966⟩

private noncomputable def pk3967 : Packet EdenMoment.prices 3967 Bundle0495.v7 :=
  witness% EdenMoment.prices 3967 Zone495.valid7 Bundle0495.v7
private theorem check3967 : test 3967 Bundle0495.v7 (EdenMoment.prices 3967) pk3967.result = true := by decide +kernel
theorem ok3967 : Done EdenMoment.prices 3967 := ⟨Bundle0495.v7,pk3967,check3967⟩
theorem ready : Complete prices 3964 3968 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3964) (EdenMoment.single ok3965)) (EdenMoment.merge (EdenMoment.single ok3966) (EdenMoment.single ok3967)))
end TiltSeg0991
#print axioms TiltSeg0991.ready
