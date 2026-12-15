import TiltDB
import TiltImport
import Zone0473
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0947

private noncomputable def pk3788 : Packet EdenMoment.prices 3788 Bundle0473.v4 :=
  witness% EdenMoment.prices 3788 Zone473.valid4 Bundle0473.v4
private theorem check3788 : test 3788 Bundle0473.v4 (EdenMoment.prices 3788) pk3788.result = true := by decide +kernel
theorem ok3788 : Done EdenMoment.prices 3788 := ⟨Bundle0473.v4,pk3788,check3788⟩

private noncomputable def pk3789 : Packet EdenMoment.prices 3789 Bundle0473.v5 :=
  witness% EdenMoment.prices 3789 Zone473.valid5 Bundle0473.v5
private theorem check3789 : test 3789 Bundle0473.v5 (EdenMoment.prices 3789) pk3789.result = true := by decide +kernel
theorem ok3789 : Done EdenMoment.prices 3789 := ⟨Bundle0473.v5,pk3789,check3789⟩

private noncomputable def pk3790 : Packet EdenMoment.prices 3790 Bundle0473.v6 :=
  witness% EdenMoment.prices 3790 Zone473.valid6 Bundle0473.v6
private theorem check3790 : test 3790 Bundle0473.v6 (EdenMoment.prices 3790) pk3790.result = true := by decide +kernel
theorem ok3790 : Done EdenMoment.prices 3790 := ⟨Bundle0473.v6,pk3790,check3790⟩

private noncomputable def pk3791 : Packet EdenMoment.prices 3791 Bundle0473.v7 :=
  witness% EdenMoment.prices 3791 Zone473.valid7 Bundle0473.v7
private theorem check3791 : test 3791 Bundle0473.v7 (EdenMoment.prices 3791) pk3791.result = true := by decide +kernel
theorem ok3791 : Done EdenMoment.prices 3791 := ⟨Bundle0473.v7,pk3791,check3791⟩
theorem ready : Complete prices 3788 3792 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3788) (EdenMoment.single ok3789)) (EdenMoment.merge (EdenMoment.single ok3790) (EdenMoment.single ok3791)))
end TiltSeg0947
#print axioms TiltSeg0947.ready
