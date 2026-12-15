import TiltDB
import TiltImport
import Zone0718
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1436

private noncomputable def pk5744 : Packet EdenMoment.prices 5744 Bundle0718.v0 :=
  witness% EdenMoment.prices 5744 Zone718.valid0 Bundle0718.v0
private theorem check5744 : test 5744 Bundle0718.v0 (EdenMoment.prices 5744) pk5744.result = true := by decide +kernel
theorem ok5744 : Done EdenMoment.prices 5744 := ⟨Bundle0718.v0,pk5744,check5744⟩

private noncomputable def pk5745 : Packet EdenMoment.prices 5745 Bundle0718.v1 :=
  witness% EdenMoment.prices 5745 Zone718.valid1 Bundle0718.v1
private theorem check5745 : test 5745 Bundle0718.v1 (EdenMoment.prices 5745) pk5745.result = true := by decide +kernel
theorem ok5745 : Done EdenMoment.prices 5745 := ⟨Bundle0718.v1,pk5745,check5745⟩

private noncomputable def pk5746 : Packet EdenMoment.prices 5746 Bundle0718.v2 :=
  witness% EdenMoment.prices 5746 Zone718.valid2 Bundle0718.v2
private theorem check5746 : test 5746 Bundle0718.v2 (EdenMoment.prices 5746) pk5746.result = true := by decide +kernel
theorem ok5746 : Done EdenMoment.prices 5746 := ⟨Bundle0718.v2,pk5746,check5746⟩

private noncomputable def pk5747 : Packet EdenMoment.prices 5747 Bundle0718.v3 :=
  witness% EdenMoment.prices 5747 Zone718.valid3 Bundle0718.v3
private theorem check5747 : test 5747 Bundle0718.v3 (EdenMoment.prices 5747) pk5747.result = true := by decide +kernel
theorem ok5747 : Done EdenMoment.prices 5747 := ⟨Bundle0718.v3,pk5747,check5747⟩
theorem ready : Complete prices 5744 5748 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5744) (EdenMoment.single ok5745)) (EdenMoment.merge (EdenMoment.single ok5746) (EdenMoment.single ok5747)))
end TiltSeg1436
#print axioms TiltSeg1436.ready
