import TiltDB
import TiltImport
import Zone0093
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0187

private noncomputable def pk748 : Packet EdenMoment.prices 748 Bundle0093.v4 :=
  witness% EdenMoment.prices 748 Zone93.valid4 Bundle0093.v4
private theorem check748 : test 748 Bundle0093.v4 (EdenMoment.prices 748) pk748.result = true := by decide +kernel
theorem ok748 : Done EdenMoment.prices 748 := ⟨Bundle0093.v4,pk748,check748⟩

private noncomputable def pk749 : Packet EdenMoment.prices 749 Bundle0093.v5 :=
  witness% EdenMoment.prices 749 Zone93.valid5 Bundle0093.v5
private theorem check749 : test 749 Bundle0093.v5 (EdenMoment.prices 749) pk749.result = true := by decide +kernel
theorem ok749 : Done EdenMoment.prices 749 := ⟨Bundle0093.v5,pk749,check749⟩

private noncomputable def pk750 : Packet EdenMoment.prices 750 Bundle0093.v6 :=
  witness% EdenMoment.prices 750 Zone93.valid6 Bundle0093.v6
private theorem check750 : test 750 Bundle0093.v6 (EdenMoment.prices 750) pk750.result = true := by decide +kernel
theorem ok750 : Done EdenMoment.prices 750 := ⟨Bundle0093.v6,pk750,check750⟩

private noncomputable def pk751 : Packet EdenMoment.prices 751 Bundle0093.v7 :=
  witness% EdenMoment.prices 751 Zone93.valid7 Bundle0093.v7
private theorem check751 : test 751 Bundle0093.v7 (EdenMoment.prices 751) pk751.result = true := by decide +kernel
theorem ok751 : Done EdenMoment.prices 751 := ⟨Bundle0093.v7,pk751,check751⟩
theorem ready : Complete prices 748 752 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok748) (EdenMoment.single ok749)) (EdenMoment.merge (EdenMoment.single ok750) (EdenMoment.single ok751)))
end TiltSeg0187
#print axioms TiltSeg0187.ready
