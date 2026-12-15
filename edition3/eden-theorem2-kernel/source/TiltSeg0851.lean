import TiltDB
import TiltImport
import Zone0425
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0851

private noncomputable def pk3404 : Packet EdenMoment.prices 3404 Bundle0425.v4 :=
  witness% EdenMoment.prices 3404 Zone425.valid4 Bundle0425.v4
private theorem check3404 : test 3404 Bundle0425.v4 (EdenMoment.prices 3404) pk3404.result = true := by decide +kernel
theorem ok3404 : Done EdenMoment.prices 3404 := ⟨Bundle0425.v4,pk3404,check3404⟩

private noncomputable def pk3405 : Packet EdenMoment.prices 3405 Bundle0425.v5 :=
  witness% EdenMoment.prices 3405 Zone425.valid5 Bundle0425.v5
private theorem check3405 : test 3405 Bundle0425.v5 (EdenMoment.prices 3405) pk3405.result = true := by decide +kernel
theorem ok3405 : Done EdenMoment.prices 3405 := ⟨Bundle0425.v5,pk3405,check3405⟩

private noncomputable def pk3406 : Packet EdenMoment.prices 3406 Bundle0425.v6 :=
  witness% EdenMoment.prices 3406 Zone425.valid6 Bundle0425.v6
private theorem check3406 : test 3406 Bundle0425.v6 (EdenMoment.prices 3406) pk3406.result = true := by decide +kernel
theorem ok3406 : Done EdenMoment.prices 3406 := ⟨Bundle0425.v6,pk3406,check3406⟩

private noncomputable def pk3407 : Packet EdenMoment.prices 3407 Bundle0425.v7 :=
  witness% EdenMoment.prices 3407 Zone425.valid7 Bundle0425.v7
private theorem check3407 : test 3407 Bundle0425.v7 (EdenMoment.prices 3407) pk3407.result = true := by decide +kernel
theorem ok3407 : Done EdenMoment.prices 3407 := ⟨Bundle0425.v7,pk3407,check3407⟩
theorem ready : Complete prices 3404 3408 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3404) (EdenMoment.single ok3405)) (EdenMoment.merge (EdenMoment.single ok3406) (EdenMoment.single ok3407)))
end TiltSeg0851
#print axioms TiltSeg0851.ready
