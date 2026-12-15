import TiltDB
import TiltImport
import Zone0424
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0849

private noncomputable def pk3396 : Packet EdenMoment.prices 3396 Bundle0424.v4 :=
  witness% EdenMoment.prices 3396 Zone424.valid4 Bundle0424.v4
private theorem check3396 : test 3396 Bundle0424.v4 (EdenMoment.prices 3396) pk3396.result = true := by decide +kernel
theorem ok3396 : Done EdenMoment.prices 3396 := ⟨Bundle0424.v4,pk3396,check3396⟩

private noncomputable def pk3397 : Packet EdenMoment.prices 3397 Bundle0424.v5 :=
  witness% EdenMoment.prices 3397 Zone424.valid5 Bundle0424.v5
private theorem check3397 : test 3397 Bundle0424.v5 (EdenMoment.prices 3397) pk3397.result = true := by decide +kernel
theorem ok3397 : Done EdenMoment.prices 3397 := ⟨Bundle0424.v5,pk3397,check3397⟩

private noncomputable def pk3398 : Packet EdenMoment.prices 3398 Bundle0424.v6 :=
  witness% EdenMoment.prices 3398 Zone424.valid6 Bundle0424.v6
private theorem check3398 : test 3398 Bundle0424.v6 (EdenMoment.prices 3398) pk3398.result = true := by decide +kernel
theorem ok3398 : Done EdenMoment.prices 3398 := ⟨Bundle0424.v6,pk3398,check3398⟩

private noncomputable def pk3399 : Packet EdenMoment.prices 3399 Bundle0424.v7 :=
  witness% EdenMoment.prices 3399 Zone424.valid7 Bundle0424.v7
private theorem check3399 : test 3399 Bundle0424.v7 (EdenMoment.prices 3399) pk3399.result = true := by decide +kernel
theorem ok3399 : Done EdenMoment.prices 3399 := ⟨Bundle0424.v7,pk3399,check3399⟩
theorem ready : Complete prices 3396 3400 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3396) (EdenMoment.single ok3397)) (EdenMoment.merge (EdenMoment.single ok3398) (EdenMoment.single ok3399)))
end TiltSeg0849
#print axioms TiltSeg0849.ready
