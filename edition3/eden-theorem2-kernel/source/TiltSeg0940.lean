import TiltDB
import TiltImport
import Zone0470
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0940

private noncomputable def pk3760 : Packet EdenMoment.prices 3760 Bundle0470.v0 :=
  witness% EdenMoment.prices 3760 Zone470.valid0 Bundle0470.v0
private theorem check3760 : test 3760 Bundle0470.v0 (EdenMoment.prices 3760) pk3760.result = true := by decide +kernel
theorem ok3760 : Done EdenMoment.prices 3760 := ⟨Bundle0470.v0,pk3760,check3760⟩

private noncomputable def pk3761 : Packet EdenMoment.prices 3761 Bundle0470.v1 :=
  witness% EdenMoment.prices 3761 Zone470.valid1 Bundle0470.v1
private theorem check3761 : test 3761 Bundle0470.v1 (EdenMoment.prices 3761) pk3761.result = true := by decide +kernel
theorem ok3761 : Done EdenMoment.prices 3761 := ⟨Bundle0470.v1,pk3761,check3761⟩

private noncomputable def pk3762 : Packet EdenMoment.prices 3762 Bundle0470.v2 :=
  witness% EdenMoment.prices 3762 Zone470.valid2 Bundle0470.v2
private theorem check3762 : test 3762 Bundle0470.v2 (EdenMoment.prices 3762) pk3762.result = true := by decide +kernel
theorem ok3762 : Done EdenMoment.prices 3762 := ⟨Bundle0470.v2,pk3762,check3762⟩

private noncomputable def pk3763 : Packet EdenMoment.prices 3763 Bundle0470.v3 :=
  witness% EdenMoment.prices 3763 Zone470.valid3 Bundle0470.v3
private theorem check3763 : test 3763 Bundle0470.v3 (EdenMoment.prices 3763) pk3763.result = true := by decide +kernel
theorem ok3763 : Done EdenMoment.prices 3763 := ⟨Bundle0470.v3,pk3763,check3763⟩
theorem ready : Complete prices 3760 3764 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3760) (EdenMoment.single ok3761)) (EdenMoment.merge (EdenMoment.single ok3762) (EdenMoment.single ok3763)))
end TiltSeg0940
#print axioms TiltSeg0940.ready
