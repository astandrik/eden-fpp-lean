import TiltDB
import TiltImport
import Zone0468
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0937

private noncomputable def pk3748 : Packet EdenMoment.prices 3748 Bundle0468.v4 :=
  witness% EdenMoment.prices 3748 Zone468.valid4 Bundle0468.v4
private theorem check3748 : test 3748 Bundle0468.v4 (EdenMoment.prices 3748) pk3748.result = true := by decide +kernel
theorem ok3748 : Done EdenMoment.prices 3748 := ⟨Bundle0468.v4,pk3748,check3748⟩

private noncomputable def pk3749 : Packet EdenMoment.prices 3749 Bundle0468.v5 :=
  witness% EdenMoment.prices 3749 Zone468.valid5 Bundle0468.v5
private theorem check3749 : test 3749 Bundle0468.v5 (EdenMoment.prices 3749) pk3749.result = true := by decide +kernel
theorem ok3749 : Done EdenMoment.prices 3749 := ⟨Bundle0468.v5,pk3749,check3749⟩

private noncomputable def pk3750 : Packet EdenMoment.prices 3750 Bundle0468.v6 :=
  witness% EdenMoment.prices 3750 Zone468.valid6 Bundle0468.v6
private theorem check3750 : test 3750 Bundle0468.v6 (EdenMoment.prices 3750) pk3750.result = true := by decide +kernel
theorem ok3750 : Done EdenMoment.prices 3750 := ⟨Bundle0468.v6,pk3750,check3750⟩

private noncomputable def pk3751 : Packet EdenMoment.prices 3751 Bundle0468.v7 :=
  witness% EdenMoment.prices 3751 Zone468.valid7 Bundle0468.v7
private theorem check3751 : test 3751 Bundle0468.v7 (EdenMoment.prices 3751) pk3751.result = true := by decide +kernel
theorem ok3751 : Done EdenMoment.prices 3751 := ⟨Bundle0468.v7,pk3751,check3751⟩
theorem ready : Complete prices 3748 3752 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3748) (EdenMoment.single ok3749)) (EdenMoment.merge (EdenMoment.single ok3750) (EdenMoment.single ok3751)))
end TiltSeg0937
#print axioms TiltSeg0937.ready
