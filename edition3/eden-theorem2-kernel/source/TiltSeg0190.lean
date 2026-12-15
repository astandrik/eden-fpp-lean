import TiltDB
import TiltImport
import Zone0095
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0190

private noncomputable def pk760 : Packet EdenMoment.prices 760 Bundle0095.v0 :=
  witness% EdenMoment.prices 760 Zone95.valid0 Bundle0095.v0
private theorem check760 : test 760 Bundle0095.v0 (EdenMoment.prices 760) pk760.result = true := by decide +kernel
theorem ok760 : Done EdenMoment.prices 760 := ⟨Bundle0095.v0,pk760,check760⟩

private noncomputable def pk761 : Packet EdenMoment.prices 761 Bundle0095.v1 :=
  witness% EdenMoment.prices 761 Zone95.valid1 Bundle0095.v1
private theorem check761 : test 761 Bundle0095.v1 (EdenMoment.prices 761) pk761.result = true := by decide +kernel
theorem ok761 : Done EdenMoment.prices 761 := ⟨Bundle0095.v1,pk761,check761⟩

private noncomputable def pk762 : Packet EdenMoment.prices 762 Bundle0095.v2 :=
  witness% EdenMoment.prices 762 Zone95.valid2 Bundle0095.v2
private theorem check762 : test 762 Bundle0095.v2 (EdenMoment.prices 762) pk762.result = true := by decide +kernel
theorem ok762 : Done EdenMoment.prices 762 := ⟨Bundle0095.v2,pk762,check762⟩

private noncomputable def pk763 : Packet EdenMoment.prices 763 Bundle0095.v3 :=
  witness% EdenMoment.prices 763 Zone95.valid3 Bundle0095.v3
private theorem check763 : test 763 Bundle0095.v3 (EdenMoment.prices 763) pk763.result = true := by decide +kernel
theorem ok763 : Done EdenMoment.prices 763 := ⟨Bundle0095.v3,pk763,check763⟩
theorem ready : Complete prices 760 764 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok760) (EdenMoment.single ok761)) (EdenMoment.merge (EdenMoment.single ok762) (EdenMoment.single ok763)))
end TiltSeg0190
#print axioms TiltSeg0190.ready
