import TiltDB
import TiltImport
import Zone0701
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1403

private noncomputable def pk5612 : Packet EdenMoment.prices 5612 Bundle0701.v4 :=
  witness% EdenMoment.prices 5612 Zone701.valid4 Bundle0701.v4
private theorem check5612 : test 5612 Bundle0701.v4 (EdenMoment.prices 5612) pk5612.result = true := by decide +kernel
theorem ok5612 : Done EdenMoment.prices 5612 := ⟨Bundle0701.v4,pk5612,check5612⟩

private noncomputable def pk5613 : Packet EdenMoment.prices 5613 Bundle0701.v5 :=
  witness% EdenMoment.prices 5613 Zone701.valid5 Bundle0701.v5
private theorem check5613 : test 5613 Bundle0701.v5 (EdenMoment.prices 5613) pk5613.result = true := by decide +kernel
theorem ok5613 : Done EdenMoment.prices 5613 := ⟨Bundle0701.v5,pk5613,check5613⟩

private noncomputable def pk5614 : Packet EdenMoment.prices 5614 Bundle0701.v6 :=
  witness% EdenMoment.prices 5614 Zone701.valid6 Bundle0701.v6
private theorem check5614 : test 5614 Bundle0701.v6 (EdenMoment.prices 5614) pk5614.result = true := by decide +kernel
theorem ok5614 : Done EdenMoment.prices 5614 := ⟨Bundle0701.v6,pk5614,check5614⟩

private noncomputable def pk5615 : Packet EdenMoment.prices 5615 Bundle0701.v7 :=
  witness% EdenMoment.prices 5615 Zone701.valid7 Bundle0701.v7
private theorem check5615 : test 5615 Bundle0701.v7 (EdenMoment.prices 5615) pk5615.result = true := by decide +kernel
theorem ok5615 : Done EdenMoment.prices 5615 := ⟨Bundle0701.v7,pk5615,check5615⟩
theorem ready : Complete prices 5612 5616 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5612) (EdenMoment.single ok5613)) (EdenMoment.merge (EdenMoment.single ok5614) (EdenMoment.single ok5615)))
end TiltSeg1403
#print axioms TiltSeg1403.ready
