import TiltDB
import TiltImport
import Zone0084
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0168

private noncomputable def pk672 : Packet EdenMoment.prices 672 Bundle0084.v0 :=
  witness% EdenMoment.prices 672 Zone84.valid0 Bundle0084.v0
private theorem check672 : test 672 Bundle0084.v0 (EdenMoment.prices 672) pk672.result = true := by decide +kernel
theorem ok672 : Done EdenMoment.prices 672 := ⟨Bundle0084.v0,pk672,check672⟩

private noncomputable def pk673 : Packet EdenMoment.prices 673 Bundle0084.v1 :=
  witness% EdenMoment.prices 673 Zone84.valid1 Bundle0084.v1
private theorem check673 : test 673 Bundle0084.v1 (EdenMoment.prices 673) pk673.result = true := by decide +kernel
theorem ok673 : Done EdenMoment.prices 673 := ⟨Bundle0084.v1,pk673,check673⟩

private noncomputable def pk674 : Packet EdenMoment.prices 674 Bundle0084.v2 :=
  witness% EdenMoment.prices 674 Zone84.valid2 Bundle0084.v2
private theorem check674 : test 674 Bundle0084.v2 (EdenMoment.prices 674) pk674.result = true := by decide +kernel
theorem ok674 : Done EdenMoment.prices 674 := ⟨Bundle0084.v2,pk674,check674⟩

private noncomputable def pk675 : Packet EdenMoment.prices 675 Bundle0084.v3 :=
  witness% EdenMoment.prices 675 Zone84.valid3 Bundle0084.v3
private theorem check675 : test 675 Bundle0084.v3 (EdenMoment.prices 675) pk675.result = true := by decide +kernel
theorem ok675 : Done EdenMoment.prices 675 := ⟨Bundle0084.v3,pk675,check675⟩
theorem ready : Complete prices 672 676 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok672) (EdenMoment.single ok673)) (EdenMoment.merge (EdenMoment.single ok674) (EdenMoment.single ok675)))
end TiltSeg0168
#print axioms TiltSeg0168.ready
