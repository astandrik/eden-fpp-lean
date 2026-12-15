import TiltDB
import TiltImport
import Zone0377
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0754

private noncomputable def pk3016 : Packet EdenMoment.prices 3016 Bundle0377.v0 :=
  witness% EdenMoment.prices 3016 Zone377.valid0 Bundle0377.v0
private theorem check3016 : test 3016 Bundle0377.v0 (EdenMoment.prices 3016) pk3016.result = true := by decide +kernel
theorem ok3016 : Done EdenMoment.prices 3016 := ⟨Bundle0377.v0,pk3016,check3016⟩

private noncomputable def pk3017 : Packet EdenMoment.prices 3017 Bundle0377.v1 :=
  witness% EdenMoment.prices 3017 Zone377.valid1 Bundle0377.v1
private theorem check3017 : test 3017 Bundle0377.v1 (EdenMoment.prices 3017) pk3017.result = true := by decide +kernel
theorem ok3017 : Done EdenMoment.prices 3017 := ⟨Bundle0377.v1,pk3017,check3017⟩

private noncomputable def pk3018 : Packet EdenMoment.prices 3018 Bundle0377.v2 :=
  witness% EdenMoment.prices 3018 Zone377.valid2 Bundle0377.v2
private theorem check3018 : test 3018 Bundle0377.v2 (EdenMoment.prices 3018) pk3018.result = true := by decide +kernel
theorem ok3018 : Done EdenMoment.prices 3018 := ⟨Bundle0377.v2,pk3018,check3018⟩

private noncomputable def pk3019 : Packet EdenMoment.prices 3019 Bundle0377.v3 :=
  witness% EdenMoment.prices 3019 Zone377.valid3 Bundle0377.v3
private theorem check3019 : test 3019 Bundle0377.v3 (EdenMoment.prices 3019) pk3019.result = true := by decide +kernel
theorem ok3019 : Done EdenMoment.prices 3019 := ⟨Bundle0377.v3,pk3019,check3019⟩
theorem ready : Complete prices 3016 3020 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3016) (EdenMoment.single ok3017)) (EdenMoment.merge (EdenMoment.single ok3018) (EdenMoment.single ok3019)))
end TiltSeg0754
#print axioms TiltSeg0754.ready
