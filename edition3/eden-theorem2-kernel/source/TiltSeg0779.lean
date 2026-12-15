import TiltDB
import TiltImport
import Zone0389
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0779

private noncomputable def pk3116 : Packet EdenMoment.prices 3116 Bundle0389.v4 :=
  witness% EdenMoment.prices 3116 Zone389.valid4 Bundle0389.v4
private theorem check3116 : test 3116 Bundle0389.v4 (EdenMoment.prices 3116) pk3116.result = true := by decide +kernel
theorem ok3116 : Done EdenMoment.prices 3116 := ⟨Bundle0389.v4,pk3116,check3116⟩

private noncomputable def pk3117 : Packet EdenMoment.prices 3117 Bundle0389.v5 :=
  witness% EdenMoment.prices 3117 Zone389.valid5 Bundle0389.v5
private theorem check3117 : test 3117 Bundle0389.v5 (EdenMoment.prices 3117) pk3117.result = true := by decide +kernel
theorem ok3117 : Done EdenMoment.prices 3117 := ⟨Bundle0389.v5,pk3117,check3117⟩

private noncomputable def pk3118 : Packet EdenMoment.prices 3118 Bundle0389.v6 :=
  witness% EdenMoment.prices 3118 Zone389.valid6 Bundle0389.v6
private theorem check3118 : test 3118 Bundle0389.v6 (EdenMoment.prices 3118) pk3118.result = true := by decide +kernel
theorem ok3118 : Done EdenMoment.prices 3118 := ⟨Bundle0389.v6,pk3118,check3118⟩

private noncomputable def pk3119 : Packet EdenMoment.prices 3119 Bundle0389.v7 :=
  witness% EdenMoment.prices 3119 Zone389.valid7 Bundle0389.v7
private theorem check3119 : test 3119 Bundle0389.v7 (EdenMoment.prices 3119) pk3119.result = true := by decide +kernel
theorem ok3119 : Done EdenMoment.prices 3119 := ⟨Bundle0389.v7,pk3119,check3119⟩
theorem ready : Complete prices 3116 3120 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3116) (EdenMoment.single ok3117)) (EdenMoment.merge (EdenMoment.single ok3118) (EdenMoment.single ok3119)))
end TiltSeg0779
#print axioms TiltSeg0779.ready
