import TiltDB
import TiltImport
import Zone0710
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1421

private noncomputable def pk5684 : Packet EdenMoment.prices 5684 Bundle0710.v4 :=
  witness% EdenMoment.prices 5684 Zone710.valid4 Bundle0710.v4
private theorem check5684 : test 5684 Bundle0710.v4 (EdenMoment.prices 5684) pk5684.result = true := by decide +kernel
theorem ok5684 : Done EdenMoment.prices 5684 := ⟨Bundle0710.v4,pk5684,check5684⟩

private noncomputable def pk5685 : Packet EdenMoment.prices 5685 Bundle0710.v5 :=
  witness% EdenMoment.prices 5685 Zone710.valid5 Bundle0710.v5
private theorem check5685 : test 5685 Bundle0710.v5 (EdenMoment.prices 5685) pk5685.result = true := by decide +kernel
theorem ok5685 : Done EdenMoment.prices 5685 := ⟨Bundle0710.v5,pk5685,check5685⟩

private noncomputable def pk5686 : Packet EdenMoment.prices 5686 Bundle0710.v6 :=
  witness% EdenMoment.prices 5686 Zone710.valid6 Bundle0710.v6
private theorem check5686 : test 5686 Bundle0710.v6 (EdenMoment.prices 5686) pk5686.result = true := by decide +kernel
theorem ok5686 : Done EdenMoment.prices 5686 := ⟨Bundle0710.v6,pk5686,check5686⟩

private noncomputable def pk5687 : Packet EdenMoment.prices 5687 Bundle0710.v7 :=
  witness% EdenMoment.prices 5687 Zone710.valid7 Bundle0710.v7
private theorem check5687 : test 5687 Bundle0710.v7 (EdenMoment.prices 5687) pk5687.result = true := by decide +kernel
theorem ok5687 : Done EdenMoment.prices 5687 := ⟨Bundle0710.v7,pk5687,check5687⟩
theorem ready : Complete prices 5684 5688 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5684) (EdenMoment.single ok5685)) (EdenMoment.merge (EdenMoment.single ok5686) (EdenMoment.single ok5687)))
end TiltSeg1421
#print axioms TiltSeg1421.ready
