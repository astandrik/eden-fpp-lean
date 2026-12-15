import TiltDB
import TiltImport
import Zone0717
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1435

private noncomputable def pk5740 : Packet EdenMoment.prices 5740 Bundle0717.v4 :=
  witness% EdenMoment.prices 5740 Zone717.valid4 Bundle0717.v4
private theorem check5740 : test 5740 Bundle0717.v4 (EdenMoment.prices 5740) pk5740.result = true := by decide +kernel
theorem ok5740 : Done EdenMoment.prices 5740 := ⟨Bundle0717.v4,pk5740,check5740⟩

private noncomputable def pk5741 : Packet EdenMoment.prices 5741 Bundle0717.v5 :=
  witness% EdenMoment.prices 5741 Zone717.valid5 Bundle0717.v5
private theorem check5741 : test 5741 Bundle0717.v5 (EdenMoment.prices 5741) pk5741.result = true := by decide +kernel
theorem ok5741 : Done EdenMoment.prices 5741 := ⟨Bundle0717.v5,pk5741,check5741⟩

private noncomputable def pk5742 : Packet EdenMoment.prices 5742 Bundle0717.v6 :=
  witness% EdenMoment.prices 5742 Zone717.valid6 Bundle0717.v6
private theorem check5742 : test 5742 Bundle0717.v6 (EdenMoment.prices 5742) pk5742.result = true := by decide +kernel
theorem ok5742 : Done EdenMoment.prices 5742 := ⟨Bundle0717.v6,pk5742,check5742⟩

private noncomputable def pk5743 : Packet EdenMoment.prices 5743 Bundle0717.v7 :=
  witness% EdenMoment.prices 5743 Zone717.valid7 Bundle0717.v7
private theorem check5743 : test 5743 Bundle0717.v7 (EdenMoment.prices 5743) pk5743.result = true := by decide +kernel
theorem ok5743 : Done EdenMoment.prices 5743 := ⟨Bundle0717.v7,pk5743,check5743⟩
theorem ready : Complete prices 5740 5744 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5740) (EdenMoment.single ok5741)) (EdenMoment.merge (EdenMoment.single ok5742) (EdenMoment.single ok5743)))
end TiltSeg1435
#print axioms TiltSeg1435.ready
