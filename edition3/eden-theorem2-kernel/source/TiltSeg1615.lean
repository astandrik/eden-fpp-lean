import TiltDB
import TiltImport
import Zone0807
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1615

private noncomputable def pk6460 : Packet EdenMoment.prices 6460 Bundle0807.v4 :=
  witness% EdenMoment.prices 6460 Zone807.valid4 Bundle0807.v4
private theorem check6460 : test 6460 Bundle0807.v4 (EdenMoment.prices 6460) pk6460.result = true := by decide +kernel
theorem ok6460 : Done EdenMoment.prices 6460 := ⟨Bundle0807.v4,pk6460,check6460⟩

private noncomputable def pk6461 : Packet EdenMoment.prices 6461 Bundle0807.v5 :=
  witness% EdenMoment.prices 6461 Zone807.valid5 Bundle0807.v5
private theorem check6461 : test 6461 Bundle0807.v5 (EdenMoment.prices 6461) pk6461.result = true := by decide +kernel
theorem ok6461 : Done EdenMoment.prices 6461 := ⟨Bundle0807.v5,pk6461,check6461⟩

private noncomputable def pk6462 : Packet EdenMoment.prices 6462 Bundle0807.v6 :=
  witness% EdenMoment.prices 6462 Zone807.valid6 Bundle0807.v6
private theorem check6462 : test 6462 Bundle0807.v6 (EdenMoment.prices 6462) pk6462.result = true := by decide +kernel
theorem ok6462 : Done EdenMoment.prices 6462 := ⟨Bundle0807.v6,pk6462,check6462⟩

private noncomputable def pk6463 : Packet EdenMoment.prices 6463 Bundle0807.v7 :=
  witness% EdenMoment.prices 6463 Zone807.valid7 Bundle0807.v7
private theorem check6463 : test 6463 Bundle0807.v7 (EdenMoment.prices 6463) pk6463.result = true := by decide +kernel
theorem ok6463 : Done EdenMoment.prices 6463 := ⟨Bundle0807.v7,pk6463,check6463⟩
theorem ready : Complete prices 6460 6464 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6460) (EdenMoment.single ok6461)) (EdenMoment.merge (EdenMoment.single ok6462) (EdenMoment.single ok6463)))
end TiltSeg1615
#print axioms TiltSeg1615.ready
