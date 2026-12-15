import TiltDB
import TiltImport
import Zone0474
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0948

private noncomputable def pk3792 : Packet EdenMoment.prices 3792 Bundle0474.v0 :=
  witness% EdenMoment.prices 3792 Zone474.valid0 Bundle0474.v0
private theorem check3792 : test 3792 Bundle0474.v0 (EdenMoment.prices 3792) pk3792.result = true := by decide +kernel
theorem ok3792 : Done EdenMoment.prices 3792 := ⟨Bundle0474.v0,pk3792,check3792⟩

private noncomputable def pk3793 : Packet EdenMoment.prices 3793 Bundle0474.v1 :=
  witness% EdenMoment.prices 3793 Zone474.valid1 Bundle0474.v1
private theorem check3793 : test 3793 Bundle0474.v1 (EdenMoment.prices 3793) pk3793.result = true := by decide +kernel
theorem ok3793 : Done EdenMoment.prices 3793 := ⟨Bundle0474.v1,pk3793,check3793⟩

private noncomputable def pk3794 : Packet EdenMoment.prices 3794 Bundle0474.v2 :=
  witness% EdenMoment.prices 3794 Zone474.valid2 Bundle0474.v2
private theorem check3794 : test 3794 Bundle0474.v2 (EdenMoment.prices 3794) pk3794.result = true := by decide +kernel
theorem ok3794 : Done EdenMoment.prices 3794 := ⟨Bundle0474.v2,pk3794,check3794⟩

private noncomputable def pk3795 : Packet EdenMoment.prices 3795 Bundle0474.v3 :=
  witness% EdenMoment.prices 3795 Zone474.valid3 Bundle0474.v3
private theorem check3795 : test 3795 Bundle0474.v3 (EdenMoment.prices 3795) pk3795.result = true := by decide +kernel
theorem ok3795 : Done EdenMoment.prices 3795 := ⟨Bundle0474.v3,pk3795,check3795⟩
theorem ready : Complete prices 3792 3796 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3792) (EdenMoment.single ok3793)) (EdenMoment.merge (EdenMoment.single ok3794) (EdenMoment.single ok3795)))
end TiltSeg0948
#print axioms TiltSeg0948.ready
