import TiltDB
import TiltImport
import Zone0595
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1190

private noncomputable def pk4760 : Packet EdenMoment.prices 4760 Bundle0595.v0 :=
  witness% EdenMoment.prices 4760 Zone595.valid0 Bundle0595.v0
private theorem check4760 : test 4760 Bundle0595.v0 (EdenMoment.prices 4760) pk4760.result = true := by decide +kernel
theorem ok4760 : Done EdenMoment.prices 4760 := ⟨Bundle0595.v0,pk4760,check4760⟩

private noncomputable def pk4761 : Packet EdenMoment.prices 4761 Bundle0595.v1 :=
  witness% EdenMoment.prices 4761 Zone595.valid1 Bundle0595.v1
private theorem check4761 : test 4761 Bundle0595.v1 (EdenMoment.prices 4761) pk4761.result = true := by decide +kernel
theorem ok4761 : Done EdenMoment.prices 4761 := ⟨Bundle0595.v1,pk4761,check4761⟩

private noncomputable def pk4762 : Packet EdenMoment.prices 4762 Bundle0595.v2 :=
  witness% EdenMoment.prices 4762 Zone595.valid2 Bundle0595.v2
private theorem check4762 : test 4762 Bundle0595.v2 (EdenMoment.prices 4762) pk4762.result = true := by decide +kernel
theorem ok4762 : Done EdenMoment.prices 4762 := ⟨Bundle0595.v2,pk4762,check4762⟩

private noncomputable def pk4763 : Packet EdenMoment.prices 4763 Bundle0595.v3 :=
  witness% EdenMoment.prices 4763 Zone595.valid3 Bundle0595.v3
private theorem check4763 : test 4763 Bundle0595.v3 (EdenMoment.prices 4763) pk4763.result = true := by decide +kernel
theorem ok4763 : Done EdenMoment.prices 4763 := ⟨Bundle0595.v3,pk4763,check4763⟩
theorem ready : Complete prices 4760 4764 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4760) (EdenMoment.single ok4761)) (EdenMoment.merge (EdenMoment.single ok4762) (EdenMoment.single ok4763)))
end TiltSeg1190
#print axioms TiltSeg1190.ready
