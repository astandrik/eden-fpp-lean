import TiltDB
import TiltImport
import Zone0435
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0871

private noncomputable def pk3484 : Packet EdenMoment.prices 3484 Bundle0435.v4 :=
  witness% EdenMoment.prices 3484 Zone435.valid4 Bundle0435.v4
private theorem check3484 : test 3484 Bundle0435.v4 (EdenMoment.prices 3484) pk3484.result = true := by decide +kernel
theorem ok3484 : Done EdenMoment.prices 3484 := ⟨Bundle0435.v4,pk3484,check3484⟩

private noncomputable def pk3485 : Packet EdenMoment.prices 3485 Bundle0435.v5 :=
  witness% EdenMoment.prices 3485 Zone435.valid5 Bundle0435.v5
private theorem check3485 : test 3485 Bundle0435.v5 (EdenMoment.prices 3485) pk3485.result = true := by decide +kernel
theorem ok3485 : Done EdenMoment.prices 3485 := ⟨Bundle0435.v5,pk3485,check3485⟩

private noncomputable def pk3486 : Packet EdenMoment.prices 3486 Bundle0435.v6 :=
  witness% EdenMoment.prices 3486 Zone435.valid6 Bundle0435.v6
private theorem check3486 : test 3486 Bundle0435.v6 (EdenMoment.prices 3486) pk3486.result = true := by decide +kernel
theorem ok3486 : Done EdenMoment.prices 3486 := ⟨Bundle0435.v6,pk3486,check3486⟩

private noncomputable def pk3487 : Packet EdenMoment.prices 3487 Bundle0435.v7 :=
  witness% EdenMoment.prices 3487 Zone435.valid7 Bundle0435.v7
private theorem check3487 : test 3487 Bundle0435.v7 (EdenMoment.prices 3487) pk3487.result = true := by decide +kernel
theorem ok3487 : Done EdenMoment.prices 3487 := ⟨Bundle0435.v7,pk3487,check3487⟩
theorem ready : Complete prices 3484 3488 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3484) (EdenMoment.single ok3485)) (EdenMoment.merge (EdenMoment.single ok3486) (EdenMoment.single ok3487)))
end TiltSeg0871
#print axioms TiltSeg0871.ready
