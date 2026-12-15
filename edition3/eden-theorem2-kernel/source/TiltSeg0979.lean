import TiltDB
import TiltImport
import Zone0489
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0979

private noncomputable def pk3916 : Packet EdenMoment.prices 3916 Bundle0489.v4 :=
  witness% EdenMoment.prices 3916 Zone489.valid4 Bundle0489.v4
private theorem check3916 : test 3916 Bundle0489.v4 (EdenMoment.prices 3916) pk3916.result = true := by decide +kernel
theorem ok3916 : Done EdenMoment.prices 3916 := ⟨Bundle0489.v4,pk3916,check3916⟩

private noncomputable def pk3917 : Packet EdenMoment.prices 3917 Bundle0489.v5 :=
  witness% EdenMoment.prices 3917 Zone489.valid5 Bundle0489.v5
private theorem check3917 : test 3917 Bundle0489.v5 (EdenMoment.prices 3917) pk3917.result = true := by decide +kernel
theorem ok3917 : Done EdenMoment.prices 3917 := ⟨Bundle0489.v5,pk3917,check3917⟩

private noncomputable def pk3918 : Packet EdenMoment.prices 3918 Bundle0489.v6 :=
  witness% EdenMoment.prices 3918 Zone489.valid6 Bundle0489.v6
private theorem check3918 : test 3918 Bundle0489.v6 (EdenMoment.prices 3918) pk3918.result = true := by decide +kernel
theorem ok3918 : Done EdenMoment.prices 3918 := ⟨Bundle0489.v6,pk3918,check3918⟩

private noncomputable def pk3919 : Packet EdenMoment.prices 3919 Bundle0489.v7 :=
  witness% EdenMoment.prices 3919 Zone489.valid7 Bundle0489.v7
private theorem check3919 : test 3919 Bundle0489.v7 (EdenMoment.prices 3919) pk3919.result = true := by decide +kernel
theorem ok3919 : Done EdenMoment.prices 3919 := ⟨Bundle0489.v7,pk3919,check3919⟩
theorem ready : Complete prices 3916 3920 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3916) (EdenMoment.single ok3917)) (EdenMoment.merge (EdenMoment.single ok3918) (EdenMoment.single ok3919)))
end TiltSeg0979
#print axioms TiltSeg0979.ready
