import TiltDB
import TiltImport
import Zone0446
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0893

private noncomputable def pk3572 : Packet EdenMoment.prices 3572 Bundle0446.v4 :=
  witness% EdenMoment.prices 3572 Zone446.valid4 Bundle0446.v4
private theorem check3572 : test 3572 Bundle0446.v4 (EdenMoment.prices 3572) pk3572.result = true := by decide +kernel
theorem ok3572 : Done EdenMoment.prices 3572 := ⟨Bundle0446.v4,pk3572,check3572⟩

private noncomputable def pk3573 : Packet EdenMoment.prices 3573 Bundle0446.v5 :=
  witness% EdenMoment.prices 3573 Zone446.valid5 Bundle0446.v5
private theorem check3573 : test 3573 Bundle0446.v5 (EdenMoment.prices 3573) pk3573.result = true := by decide +kernel
theorem ok3573 : Done EdenMoment.prices 3573 := ⟨Bundle0446.v5,pk3573,check3573⟩

private noncomputable def pk3574 : Packet EdenMoment.prices 3574 Bundle0446.v6 :=
  witness% EdenMoment.prices 3574 Zone446.valid6 Bundle0446.v6
private theorem check3574 : test 3574 Bundle0446.v6 (EdenMoment.prices 3574) pk3574.result = true := by decide +kernel
theorem ok3574 : Done EdenMoment.prices 3574 := ⟨Bundle0446.v6,pk3574,check3574⟩

private noncomputable def pk3575 : Packet EdenMoment.prices 3575 Bundle0446.v7 :=
  witness% EdenMoment.prices 3575 Zone446.valid7 Bundle0446.v7
private theorem check3575 : test 3575 Bundle0446.v7 (EdenMoment.prices 3575) pk3575.result = true := by decide +kernel
theorem ok3575 : Done EdenMoment.prices 3575 := ⟨Bundle0446.v7,pk3575,check3575⟩
theorem ready : Complete prices 3572 3576 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3572) (EdenMoment.single ok3573)) (EdenMoment.merge (EdenMoment.single ok3574) (EdenMoment.single ok3575)))
end TiltSeg0893
#print axioms TiltSeg0893.ready
