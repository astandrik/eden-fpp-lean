import TiltDB
import TiltImport
import Zone0089
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0179

private noncomputable def pk716 : Packet EdenMoment.prices 716 Bundle0089.v4 :=
  witness% EdenMoment.prices 716 Zone89.valid4 Bundle0089.v4
private theorem check716 : test 716 Bundle0089.v4 (EdenMoment.prices 716) pk716.result = true := by decide +kernel
theorem ok716 : Done EdenMoment.prices 716 := ⟨Bundle0089.v4,pk716,check716⟩

private noncomputable def pk717 : Packet EdenMoment.prices 717 Bundle0089.v5 :=
  witness% EdenMoment.prices 717 Zone89.valid5 Bundle0089.v5
private theorem check717 : test 717 Bundle0089.v5 (EdenMoment.prices 717) pk717.result = true := by decide +kernel
theorem ok717 : Done EdenMoment.prices 717 := ⟨Bundle0089.v5,pk717,check717⟩

private noncomputable def pk718 : Packet EdenMoment.prices 718 Bundle0089.v6 :=
  witness% EdenMoment.prices 718 Zone89.valid6 Bundle0089.v6
private theorem check718 : test 718 Bundle0089.v6 (EdenMoment.prices 718) pk718.result = true := by decide +kernel
theorem ok718 : Done EdenMoment.prices 718 := ⟨Bundle0089.v6,pk718,check718⟩

private noncomputable def pk719 : Packet EdenMoment.prices 719 Bundle0089.v7 :=
  witness% EdenMoment.prices 719 Zone89.valid7 Bundle0089.v7
private theorem check719 : test 719 Bundle0089.v7 (EdenMoment.prices 719) pk719.result = true := by decide +kernel
theorem ok719 : Done EdenMoment.prices 719 := ⟨Bundle0089.v7,pk719,check719⟩
theorem ready : Complete prices 716 720 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok716) (EdenMoment.single ok717)) (EdenMoment.merge (EdenMoment.single ok718) (EdenMoment.single ok719)))
end TiltSeg0179
#print axioms TiltSeg0179.ready
