import TiltDB
import TiltImport
import Zone0049
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0099

private noncomputable def pk396 : Packet EdenMoment.prices 396 Bundle0049.v4 :=
  witness% EdenMoment.prices 396 Zone49.valid4 Bundle0049.v4
private theorem check396 : test 396 Bundle0049.v4 (EdenMoment.prices 396) pk396.result = true := by decide +kernel
theorem ok396 : Done EdenMoment.prices 396 := ⟨Bundle0049.v4,pk396,check396⟩

private noncomputable def pk397 : Packet EdenMoment.prices 397 Bundle0049.v5 :=
  witness% EdenMoment.prices 397 Zone49.valid5 Bundle0049.v5
private theorem check397 : test 397 Bundle0049.v5 (EdenMoment.prices 397) pk397.result = true := by decide +kernel
theorem ok397 : Done EdenMoment.prices 397 := ⟨Bundle0049.v5,pk397,check397⟩

private noncomputable def pk398 : Packet EdenMoment.prices 398 Bundle0049.v6 :=
  witness% EdenMoment.prices 398 Zone49.valid6 Bundle0049.v6
private theorem check398 : test 398 Bundle0049.v6 (EdenMoment.prices 398) pk398.result = true := by decide +kernel
theorem ok398 : Done EdenMoment.prices 398 := ⟨Bundle0049.v6,pk398,check398⟩

private noncomputable def pk399 : Packet EdenMoment.prices 399 Bundle0049.v7 :=
  witness% EdenMoment.prices 399 Zone49.valid7 Bundle0049.v7
private theorem check399 : test 399 Bundle0049.v7 (EdenMoment.prices 399) pk399.result = true := by decide +kernel
theorem ok399 : Done EdenMoment.prices 399 := ⟨Bundle0049.v7,pk399,check399⟩
theorem ready : Complete prices 396 400 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok396) (EdenMoment.single ok397)) (EdenMoment.merge (EdenMoment.single ok398) (EdenMoment.single ok399)))
end TiltSeg0099
#print axioms TiltSeg0099.ready
