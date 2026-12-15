import TiltDB
import TiltImport
import Zone0460
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0920

private noncomputable def pk3680 : Packet EdenMoment.prices 3680 Bundle0460.v0 :=
  witness% EdenMoment.prices 3680 Zone460.valid0 Bundle0460.v0
private theorem check3680 : test 3680 Bundle0460.v0 (EdenMoment.prices 3680) pk3680.result = true := by decide +kernel
theorem ok3680 : Done EdenMoment.prices 3680 := ⟨Bundle0460.v0,pk3680,check3680⟩

private noncomputable def pk3681 : Packet EdenMoment.prices 3681 Bundle0460.v1 :=
  witness% EdenMoment.prices 3681 Zone460.valid1 Bundle0460.v1
private theorem check3681 : test 3681 Bundle0460.v1 (EdenMoment.prices 3681) pk3681.result = true := by decide +kernel
theorem ok3681 : Done EdenMoment.prices 3681 := ⟨Bundle0460.v1,pk3681,check3681⟩

private noncomputable def pk3682 : Packet EdenMoment.prices 3682 Bundle0460.v2 :=
  witness% EdenMoment.prices 3682 Zone460.valid2 Bundle0460.v2
private theorem check3682 : test 3682 Bundle0460.v2 (EdenMoment.prices 3682) pk3682.result = true := by decide +kernel
theorem ok3682 : Done EdenMoment.prices 3682 := ⟨Bundle0460.v2,pk3682,check3682⟩

private noncomputable def pk3683 : Packet EdenMoment.prices 3683 Bundle0460.v3 :=
  witness% EdenMoment.prices 3683 Zone460.valid3 Bundle0460.v3
private theorem check3683 : test 3683 Bundle0460.v3 (EdenMoment.prices 3683) pk3683.result = true := by decide +kernel
theorem ok3683 : Done EdenMoment.prices 3683 := ⟨Bundle0460.v3,pk3683,check3683⟩
theorem ready : Complete prices 3680 3684 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3680) (EdenMoment.single ok3681)) (EdenMoment.merge (EdenMoment.single ok3682) (EdenMoment.single ok3683)))
end TiltSeg0920
#print axioms TiltSeg0920.ready
