import TiltDB
import TiltImport
import Zone0465
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0931

private noncomputable def pk3724 : Packet EdenMoment.prices 3724 Bundle0465.v4 :=
  witness% EdenMoment.prices 3724 Zone465.valid4 Bundle0465.v4
private theorem check3724 : test 3724 Bundle0465.v4 (EdenMoment.prices 3724) pk3724.result = true := by decide +kernel
theorem ok3724 : Done EdenMoment.prices 3724 := ⟨Bundle0465.v4,pk3724,check3724⟩

private noncomputable def pk3725 : Packet EdenMoment.prices 3725 Bundle0465.v5 :=
  witness% EdenMoment.prices 3725 Zone465.valid5 Bundle0465.v5
private theorem check3725 : test 3725 Bundle0465.v5 (EdenMoment.prices 3725) pk3725.result = true := by decide +kernel
theorem ok3725 : Done EdenMoment.prices 3725 := ⟨Bundle0465.v5,pk3725,check3725⟩

private noncomputable def pk3726 : Packet EdenMoment.prices 3726 Bundle0465.v6 :=
  witness% EdenMoment.prices 3726 Zone465.valid6 Bundle0465.v6
private theorem check3726 : test 3726 Bundle0465.v6 (EdenMoment.prices 3726) pk3726.result = true := by decide +kernel
theorem ok3726 : Done EdenMoment.prices 3726 := ⟨Bundle0465.v6,pk3726,check3726⟩

private noncomputable def pk3727 : Packet EdenMoment.prices 3727 Bundle0465.v7 :=
  witness% EdenMoment.prices 3727 Zone465.valid7 Bundle0465.v7
private theorem check3727 : test 3727 Bundle0465.v7 (EdenMoment.prices 3727) pk3727.result = true := by decide +kernel
theorem ok3727 : Done EdenMoment.prices 3727 := ⟨Bundle0465.v7,pk3727,check3727⟩
theorem ready : Complete prices 3724 3728 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3724) (EdenMoment.single ok3725)) (EdenMoment.merge (EdenMoment.single ok3726) (EdenMoment.single ok3727)))
end TiltSeg0931
#print axioms TiltSeg0931.ready
