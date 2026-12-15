import TiltDB
import TiltImport
import Zone0452
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0904

private noncomputable def pk3616 : Packet EdenMoment.prices 3616 Bundle0452.v0 :=
  witness% EdenMoment.prices 3616 Zone452.valid0 Bundle0452.v0
private theorem check3616 : test 3616 Bundle0452.v0 (EdenMoment.prices 3616) pk3616.result = true := by decide +kernel
theorem ok3616 : Done EdenMoment.prices 3616 := ⟨Bundle0452.v0,pk3616,check3616⟩

private noncomputable def pk3617 : Packet EdenMoment.prices 3617 Bundle0452.v1 :=
  witness% EdenMoment.prices 3617 Zone452.valid1 Bundle0452.v1
private theorem check3617 : test 3617 Bundle0452.v1 (EdenMoment.prices 3617) pk3617.result = true := by decide +kernel
theorem ok3617 : Done EdenMoment.prices 3617 := ⟨Bundle0452.v1,pk3617,check3617⟩

private noncomputable def pk3618 : Packet EdenMoment.prices 3618 Bundle0452.v2 :=
  witness% EdenMoment.prices 3618 Zone452.valid2 Bundle0452.v2
private theorem check3618 : test 3618 Bundle0452.v2 (EdenMoment.prices 3618) pk3618.result = true := by decide +kernel
theorem ok3618 : Done EdenMoment.prices 3618 := ⟨Bundle0452.v2,pk3618,check3618⟩

private noncomputable def pk3619 : Packet EdenMoment.prices 3619 Bundle0452.v3 :=
  witness% EdenMoment.prices 3619 Zone452.valid3 Bundle0452.v3
private theorem check3619 : test 3619 Bundle0452.v3 (EdenMoment.prices 3619) pk3619.result = true := by decide +kernel
theorem ok3619 : Done EdenMoment.prices 3619 := ⟨Bundle0452.v3,pk3619,check3619⟩
theorem ready : Complete prices 3616 3620 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3616) (EdenMoment.single ok3617)) (EdenMoment.merge (EdenMoment.single ok3618) (EdenMoment.single ok3619)))
end TiltSeg0904
#print axioms TiltSeg0904.ready
