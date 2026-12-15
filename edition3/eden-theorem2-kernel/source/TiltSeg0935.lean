import TiltDB
import TiltImport
import Zone0467
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0935

private noncomputable def pk3740 : Packet EdenMoment.prices 3740 Bundle0467.v4 :=
  witness% EdenMoment.prices 3740 Zone467.valid4 Bundle0467.v4
private theorem check3740 : test 3740 Bundle0467.v4 (EdenMoment.prices 3740) pk3740.result = true := by decide +kernel
theorem ok3740 : Done EdenMoment.prices 3740 := ⟨Bundle0467.v4,pk3740,check3740⟩

private noncomputable def pk3741 : Packet EdenMoment.prices 3741 Bundle0467.v5 :=
  witness% EdenMoment.prices 3741 Zone467.valid5 Bundle0467.v5
private theorem check3741 : test 3741 Bundle0467.v5 (EdenMoment.prices 3741) pk3741.result = true := by decide +kernel
theorem ok3741 : Done EdenMoment.prices 3741 := ⟨Bundle0467.v5,pk3741,check3741⟩

private noncomputable def pk3742 : Packet EdenMoment.prices 3742 Bundle0467.v6 :=
  witness% EdenMoment.prices 3742 Zone467.valid6 Bundle0467.v6
private theorem check3742 : test 3742 Bundle0467.v6 (EdenMoment.prices 3742) pk3742.result = true := by decide +kernel
theorem ok3742 : Done EdenMoment.prices 3742 := ⟨Bundle0467.v6,pk3742,check3742⟩

private noncomputable def pk3743 : Packet EdenMoment.prices 3743 Bundle0467.v7 :=
  witness% EdenMoment.prices 3743 Zone467.valid7 Bundle0467.v7
private theorem check3743 : test 3743 Bundle0467.v7 (EdenMoment.prices 3743) pk3743.result = true := by decide +kernel
theorem ok3743 : Done EdenMoment.prices 3743 := ⟨Bundle0467.v7,pk3743,check3743⟩
theorem ready : Complete prices 3740 3744 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3740) (EdenMoment.single ok3741)) (EdenMoment.merge (EdenMoment.single ok3742) (EdenMoment.single ok3743)))
end TiltSeg0935
#print axioms TiltSeg0935.ready
