import TiltDB
import TiltImport
import Zone0576
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1153

private noncomputable def pk4612 : Packet EdenMoment.prices 4612 Bundle0576.v4 :=
  witness% EdenMoment.prices 4612 Zone576.valid4 Bundle0576.v4
private theorem check4612 : test 4612 Bundle0576.v4 (EdenMoment.prices 4612) pk4612.result = true := by decide +kernel
theorem ok4612 : Done EdenMoment.prices 4612 := ⟨Bundle0576.v4,pk4612,check4612⟩

private noncomputable def pk4613 : Packet EdenMoment.prices 4613 Bundle0576.v5 :=
  witness% EdenMoment.prices 4613 Zone576.valid5 Bundle0576.v5
private theorem check4613 : test 4613 Bundle0576.v5 (EdenMoment.prices 4613) pk4613.result = true := by decide +kernel
theorem ok4613 : Done EdenMoment.prices 4613 := ⟨Bundle0576.v5,pk4613,check4613⟩

private noncomputable def pk4614 : Packet EdenMoment.prices 4614 Bundle0576.v6 :=
  witness% EdenMoment.prices 4614 Zone576.valid6 Bundle0576.v6
private theorem check4614 : test 4614 Bundle0576.v6 (EdenMoment.prices 4614) pk4614.result = true := by decide +kernel
theorem ok4614 : Done EdenMoment.prices 4614 := ⟨Bundle0576.v6,pk4614,check4614⟩

private noncomputable def pk4615 : Packet EdenMoment.prices 4615 Bundle0576.v7 :=
  witness% EdenMoment.prices 4615 Zone576.valid7 Bundle0576.v7
private theorem check4615 : test 4615 Bundle0576.v7 (EdenMoment.prices 4615) pk4615.result = true := by decide +kernel
theorem ok4615 : Done EdenMoment.prices 4615 := ⟨Bundle0576.v7,pk4615,check4615⟩
theorem ready : Complete prices 4612 4616 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4612) (EdenMoment.single ok4613)) (EdenMoment.merge (EdenMoment.single ok4614) (EdenMoment.single ok4615)))
end TiltSeg1153
#print axioms TiltSeg1153.ready
