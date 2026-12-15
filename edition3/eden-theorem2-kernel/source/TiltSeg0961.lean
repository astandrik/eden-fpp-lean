import TiltDB
import TiltImport
import Zone0480
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0961

private noncomputable def pk3844 : Packet EdenMoment.prices 3844 Bundle0480.v4 :=
  witness% EdenMoment.prices 3844 Zone480.valid4 Bundle0480.v4
private theorem check3844 : test 3844 Bundle0480.v4 (EdenMoment.prices 3844) pk3844.result = true := by decide +kernel
theorem ok3844 : Done EdenMoment.prices 3844 := ⟨Bundle0480.v4,pk3844,check3844⟩

private noncomputable def pk3845 : Packet EdenMoment.prices 3845 Bundle0480.v5 :=
  witness% EdenMoment.prices 3845 Zone480.valid5 Bundle0480.v5
private theorem check3845 : test 3845 Bundle0480.v5 (EdenMoment.prices 3845) pk3845.result = true := by decide +kernel
theorem ok3845 : Done EdenMoment.prices 3845 := ⟨Bundle0480.v5,pk3845,check3845⟩

private noncomputable def pk3846 : Packet EdenMoment.prices 3846 Bundle0480.v6 :=
  witness% EdenMoment.prices 3846 Zone480.valid6 Bundle0480.v6
private theorem check3846 : test 3846 Bundle0480.v6 (EdenMoment.prices 3846) pk3846.result = true := by decide +kernel
theorem ok3846 : Done EdenMoment.prices 3846 := ⟨Bundle0480.v6,pk3846,check3846⟩

private noncomputable def pk3847 : Packet EdenMoment.prices 3847 Bundle0480.v7 :=
  witness% EdenMoment.prices 3847 Zone480.valid7 Bundle0480.v7
private theorem check3847 : test 3847 Bundle0480.v7 (EdenMoment.prices 3847) pk3847.result = true := by decide +kernel
theorem ok3847 : Done EdenMoment.prices 3847 := ⟨Bundle0480.v7,pk3847,check3847⟩
theorem ready : Complete prices 3844 3848 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3844) (EdenMoment.single ok3845)) (EdenMoment.merge (EdenMoment.single ok3846) (EdenMoment.single ok3847)))
end TiltSeg0961
#print axioms TiltSeg0961.ready
