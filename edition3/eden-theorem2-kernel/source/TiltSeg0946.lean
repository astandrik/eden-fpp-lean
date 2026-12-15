import TiltDB
import TiltImport
import Zone0473
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0946

private noncomputable def pk3784 : Packet EdenMoment.prices 3784 Bundle0473.v0 :=
  witness% EdenMoment.prices 3784 Zone473.valid0 Bundle0473.v0
private theorem check3784 : test 3784 Bundle0473.v0 (EdenMoment.prices 3784) pk3784.result = true := by decide +kernel
theorem ok3784 : Done EdenMoment.prices 3784 := ⟨Bundle0473.v0,pk3784,check3784⟩

private noncomputable def pk3785 : Packet EdenMoment.prices 3785 Bundle0473.v1 :=
  witness% EdenMoment.prices 3785 Zone473.valid1 Bundle0473.v1
private theorem check3785 : test 3785 Bundle0473.v1 (EdenMoment.prices 3785) pk3785.result = true := by decide +kernel
theorem ok3785 : Done EdenMoment.prices 3785 := ⟨Bundle0473.v1,pk3785,check3785⟩

private noncomputable def pk3786 : Packet EdenMoment.prices 3786 Bundle0473.v2 :=
  witness% EdenMoment.prices 3786 Zone473.valid2 Bundle0473.v2
private theorem check3786 : test 3786 Bundle0473.v2 (EdenMoment.prices 3786) pk3786.result = true := by decide +kernel
theorem ok3786 : Done EdenMoment.prices 3786 := ⟨Bundle0473.v2,pk3786,check3786⟩

private noncomputable def pk3787 : Packet EdenMoment.prices 3787 Bundle0473.v3 :=
  witness% EdenMoment.prices 3787 Zone473.valid3 Bundle0473.v3
private theorem check3787 : test 3787 Bundle0473.v3 (EdenMoment.prices 3787) pk3787.result = true := by decide +kernel
theorem ok3787 : Done EdenMoment.prices 3787 := ⟨Bundle0473.v3,pk3787,check3787⟩
theorem ready : Complete prices 3784 3788 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3784) (EdenMoment.single ok3785)) (EdenMoment.merge (EdenMoment.single ok3786) (EdenMoment.single ok3787)))
end TiltSeg0946
#print axioms TiltSeg0946.ready
