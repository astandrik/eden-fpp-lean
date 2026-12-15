import TiltDB
import TiltImport
import Zone0076
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0153

private noncomputable def pk612 : Packet EdenMoment.prices 612 Bundle0076.v4 :=
  witness% EdenMoment.prices 612 Zone76.valid4 Bundle0076.v4
private theorem check612 : test 612 Bundle0076.v4 (EdenMoment.prices 612) pk612.result = true := by decide +kernel
theorem ok612 : Done EdenMoment.prices 612 := ⟨Bundle0076.v4,pk612,check612⟩

private noncomputable def pk613 : Packet EdenMoment.prices 613 Bundle0076.v5 :=
  witness% EdenMoment.prices 613 Zone76.valid5 Bundle0076.v5
private theorem check613 : test 613 Bundle0076.v5 (EdenMoment.prices 613) pk613.result = true := by decide +kernel
theorem ok613 : Done EdenMoment.prices 613 := ⟨Bundle0076.v5,pk613,check613⟩

private noncomputable def pk614 : Packet EdenMoment.prices 614 Bundle0076.v6 :=
  witness% EdenMoment.prices 614 Zone76.valid6 Bundle0076.v6
private theorem check614 : test 614 Bundle0076.v6 (EdenMoment.prices 614) pk614.result = true := by decide +kernel
theorem ok614 : Done EdenMoment.prices 614 := ⟨Bundle0076.v6,pk614,check614⟩

private noncomputable def pk615 : Packet EdenMoment.prices 615 Bundle0076.v7 :=
  witness% EdenMoment.prices 615 Zone76.valid7 Bundle0076.v7
private theorem check615 : test 615 Bundle0076.v7 (EdenMoment.prices 615) pk615.result = true := by decide +kernel
theorem ok615 : Done EdenMoment.prices 615 := ⟨Bundle0076.v7,pk615,check615⟩
theorem ready : Complete prices 612 616 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok612) (EdenMoment.single ok613)) (EdenMoment.merge (EdenMoment.single ok614) (EdenMoment.single ok615)))
end TiltSeg0153
#print axioms TiltSeg0153.ready
