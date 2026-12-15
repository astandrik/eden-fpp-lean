import TiltDB
import TiltImport
import Zone0718
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1437

private noncomputable def pk5748 : Packet EdenMoment.prices 5748 Bundle0718.v4 :=
  witness% EdenMoment.prices 5748 Zone718.valid4 Bundle0718.v4
private theorem check5748 : test 5748 Bundle0718.v4 (EdenMoment.prices 5748) pk5748.result = true := by decide +kernel
theorem ok5748 : Done EdenMoment.prices 5748 := ⟨Bundle0718.v4,pk5748,check5748⟩

private noncomputable def pk5749 : Packet EdenMoment.prices 5749 Bundle0718.v5 :=
  witness% EdenMoment.prices 5749 Zone718.valid5 Bundle0718.v5
private theorem check5749 : test 5749 Bundle0718.v5 (EdenMoment.prices 5749) pk5749.result = true := by decide +kernel
theorem ok5749 : Done EdenMoment.prices 5749 := ⟨Bundle0718.v5,pk5749,check5749⟩

private noncomputable def pk5750 : Packet EdenMoment.prices 5750 Bundle0718.v6 :=
  witness% EdenMoment.prices 5750 Zone718.valid6 Bundle0718.v6
private theorem check5750 : test 5750 Bundle0718.v6 (EdenMoment.prices 5750) pk5750.result = true := by decide +kernel
theorem ok5750 : Done EdenMoment.prices 5750 := ⟨Bundle0718.v6,pk5750,check5750⟩

private noncomputable def pk5751 : Packet EdenMoment.prices 5751 Bundle0718.v7 :=
  witness% EdenMoment.prices 5751 Zone718.valid7 Bundle0718.v7
private theorem check5751 : test 5751 Bundle0718.v7 (EdenMoment.prices 5751) pk5751.result = true := by decide +kernel
theorem ok5751 : Done EdenMoment.prices 5751 := ⟨Bundle0718.v7,pk5751,check5751⟩
theorem ready : Complete prices 5748 5752 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5748) (EdenMoment.single ok5749)) (EdenMoment.merge (EdenMoment.single ok5750) (EdenMoment.single ok5751)))
end TiltSeg1437
#print axioms TiltSeg1437.ready
