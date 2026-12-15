import TiltDB
import TiltImport
import Zone0682
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1365

private noncomputable def pk5460 : Packet EdenMoment.prices 5460 Bundle0682.v4 :=
  witness% EdenMoment.prices 5460 Zone682.valid4 Bundle0682.v4
private theorem check5460 : test 5460 Bundle0682.v4 (EdenMoment.prices 5460) pk5460.result = true := by decide +kernel
theorem ok5460 : Done EdenMoment.prices 5460 := ⟨Bundle0682.v4,pk5460,check5460⟩

private noncomputable def pk5461 : Packet EdenMoment.prices 5461 Bundle0682.v5 :=
  witness% EdenMoment.prices 5461 Zone682.valid5 Bundle0682.v5
private theorem check5461 : test 5461 Bundle0682.v5 (EdenMoment.prices 5461) pk5461.result = true := by decide +kernel
theorem ok5461 : Done EdenMoment.prices 5461 := ⟨Bundle0682.v5,pk5461,check5461⟩

private noncomputable def pk5462 : Packet EdenMoment.prices 5462 Bundle0682.v6 :=
  witness% EdenMoment.prices 5462 Zone682.valid6 Bundle0682.v6
private theorem check5462 : test 5462 Bundle0682.v6 (EdenMoment.prices 5462) pk5462.result = true := by decide +kernel
theorem ok5462 : Done EdenMoment.prices 5462 := ⟨Bundle0682.v6,pk5462,check5462⟩

private noncomputable def pk5463 : Packet EdenMoment.prices 5463 Bundle0682.v7 :=
  witness% EdenMoment.prices 5463 Zone682.valid7 Bundle0682.v7
private theorem check5463 : test 5463 Bundle0682.v7 (EdenMoment.prices 5463) pk5463.result = true := by decide +kernel
theorem ok5463 : Done EdenMoment.prices 5463 := ⟨Bundle0682.v7,pk5463,check5463⟩
theorem ready : Complete prices 5460 5464 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5460) (EdenMoment.single ok5461)) (EdenMoment.merge (EdenMoment.single ok5462) (EdenMoment.single ok5463)))
end TiltSeg1365
#print axioms TiltSeg1365.ready
