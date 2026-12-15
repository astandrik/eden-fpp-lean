import TiltDB
import TiltImport
import Zone0482
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0964

private noncomputable def pk3856 : Packet EdenMoment.prices 3856 Bundle0482.v0 :=
  witness% EdenMoment.prices 3856 Zone482.valid0 Bundle0482.v0
private theorem check3856 : test 3856 Bundle0482.v0 (EdenMoment.prices 3856) pk3856.result = true := by decide +kernel
theorem ok3856 : Done EdenMoment.prices 3856 := ⟨Bundle0482.v0,pk3856,check3856⟩

private noncomputable def pk3857 : Packet EdenMoment.prices 3857 Bundle0482.v1 :=
  witness% EdenMoment.prices 3857 Zone482.valid1 Bundle0482.v1
private theorem check3857 : test 3857 Bundle0482.v1 (EdenMoment.prices 3857) pk3857.result = true := by decide +kernel
theorem ok3857 : Done EdenMoment.prices 3857 := ⟨Bundle0482.v1,pk3857,check3857⟩

private noncomputable def pk3858 : Packet EdenMoment.prices 3858 Bundle0482.v2 :=
  witness% EdenMoment.prices 3858 Zone482.valid2 Bundle0482.v2
private theorem check3858 : test 3858 Bundle0482.v2 (EdenMoment.prices 3858) pk3858.result = true := by decide +kernel
theorem ok3858 : Done EdenMoment.prices 3858 := ⟨Bundle0482.v2,pk3858,check3858⟩

private noncomputable def pk3859 : Packet EdenMoment.prices 3859 Bundle0482.v3 :=
  witness% EdenMoment.prices 3859 Zone482.valid3 Bundle0482.v3
private theorem check3859 : test 3859 Bundle0482.v3 (EdenMoment.prices 3859) pk3859.result = true := by decide +kernel
theorem ok3859 : Done EdenMoment.prices 3859 := ⟨Bundle0482.v3,pk3859,check3859⟩
theorem ready : Complete prices 3856 3860 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3856) (EdenMoment.single ok3857)) (EdenMoment.merge (EdenMoment.single ok3858) (EdenMoment.single ok3859)))
end TiltSeg0964
#print axioms TiltSeg0964.ready
