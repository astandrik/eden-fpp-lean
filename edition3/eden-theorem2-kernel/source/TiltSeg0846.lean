import TiltDB
import TiltImport
import Zone0423
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0846

private noncomputable def pk3384 : Packet EdenMoment.prices 3384 Bundle0423.v0 :=
  witness% EdenMoment.prices 3384 Zone423.valid0 Bundle0423.v0
private theorem check3384 : test 3384 Bundle0423.v0 (EdenMoment.prices 3384) pk3384.result = true := by decide +kernel
theorem ok3384 : Done EdenMoment.prices 3384 := ⟨Bundle0423.v0,pk3384,check3384⟩

private noncomputable def pk3385 : Packet EdenMoment.prices 3385 Bundle0423.v1 :=
  witness% EdenMoment.prices 3385 Zone423.valid1 Bundle0423.v1
private theorem check3385 : test 3385 Bundle0423.v1 (EdenMoment.prices 3385) pk3385.result = true := by decide +kernel
theorem ok3385 : Done EdenMoment.prices 3385 := ⟨Bundle0423.v1,pk3385,check3385⟩

private noncomputable def pk3386 : Packet EdenMoment.prices 3386 Bundle0423.v2 :=
  witness% EdenMoment.prices 3386 Zone423.valid2 Bundle0423.v2
private theorem check3386 : test 3386 Bundle0423.v2 (EdenMoment.prices 3386) pk3386.result = true := by decide +kernel
theorem ok3386 : Done EdenMoment.prices 3386 := ⟨Bundle0423.v2,pk3386,check3386⟩

private noncomputable def pk3387 : Packet EdenMoment.prices 3387 Bundle0423.v3 :=
  witness% EdenMoment.prices 3387 Zone423.valid3 Bundle0423.v3
private theorem check3387 : test 3387 Bundle0423.v3 (EdenMoment.prices 3387) pk3387.result = true := by decide +kernel
theorem ok3387 : Done EdenMoment.prices 3387 := ⟨Bundle0423.v3,pk3387,check3387⟩
theorem ready : Complete prices 3384 3388 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3384) (EdenMoment.single ok3385)) (EdenMoment.merge (EdenMoment.single ok3386) (EdenMoment.single ok3387)))
end TiltSeg0846
#print axioms TiltSeg0846.ready
