import TiltDB
import TiltImport
import Zone0467
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0934

private noncomputable def pk3736 : Packet EdenMoment.prices 3736 Bundle0467.v0 :=
  witness% EdenMoment.prices 3736 Zone467.valid0 Bundle0467.v0
private theorem check3736 : test 3736 Bundle0467.v0 (EdenMoment.prices 3736) pk3736.result = true := by decide +kernel
theorem ok3736 : Done EdenMoment.prices 3736 := ⟨Bundle0467.v0,pk3736,check3736⟩

private noncomputable def pk3737 : Packet EdenMoment.prices 3737 Bundle0467.v1 :=
  witness% EdenMoment.prices 3737 Zone467.valid1 Bundle0467.v1
private theorem check3737 : test 3737 Bundle0467.v1 (EdenMoment.prices 3737) pk3737.result = true := by decide +kernel
theorem ok3737 : Done EdenMoment.prices 3737 := ⟨Bundle0467.v1,pk3737,check3737⟩

private noncomputable def pk3738 : Packet EdenMoment.prices 3738 Bundle0467.v2 :=
  witness% EdenMoment.prices 3738 Zone467.valid2 Bundle0467.v2
private theorem check3738 : test 3738 Bundle0467.v2 (EdenMoment.prices 3738) pk3738.result = true := by decide +kernel
theorem ok3738 : Done EdenMoment.prices 3738 := ⟨Bundle0467.v2,pk3738,check3738⟩

private noncomputable def pk3739 : Packet EdenMoment.prices 3739 Bundle0467.v3 :=
  witness% EdenMoment.prices 3739 Zone467.valid3 Bundle0467.v3
private theorem check3739 : test 3739 Bundle0467.v3 (EdenMoment.prices 3739) pk3739.result = true := by decide +kernel
theorem ok3739 : Done EdenMoment.prices 3739 := ⟨Bundle0467.v3,pk3739,check3739⟩
theorem ready : Complete prices 3736 3740 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3736) (EdenMoment.single ok3737)) (EdenMoment.merge (EdenMoment.single ok3738) (EdenMoment.single ok3739)))
end TiltSeg0934
#print axioms TiltSeg0934.ready
