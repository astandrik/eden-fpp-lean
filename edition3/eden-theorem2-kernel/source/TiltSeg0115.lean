import TiltDB
import TiltImport
import Zone0057
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0115

private noncomputable def pk460 : Packet EdenMoment.prices 460 Bundle0057.v4 :=
  witness% EdenMoment.prices 460 Zone57.valid4 Bundle0057.v4
private theorem check460 : test 460 Bundle0057.v4 (EdenMoment.prices 460) pk460.result = true := by decide +kernel
theorem ok460 : Done EdenMoment.prices 460 := ⟨Bundle0057.v4,pk460,check460⟩

private noncomputable def pk461 : Packet EdenMoment.prices 461 Bundle0057.v5 :=
  witness% EdenMoment.prices 461 Zone57.valid5 Bundle0057.v5
private theorem check461 : test 461 Bundle0057.v5 (EdenMoment.prices 461) pk461.result = true := by decide +kernel
theorem ok461 : Done EdenMoment.prices 461 := ⟨Bundle0057.v5,pk461,check461⟩

private noncomputable def pk462 : Packet EdenMoment.prices 462 Bundle0057.v6 :=
  witness% EdenMoment.prices 462 Zone57.valid6 Bundle0057.v6
private theorem check462 : test 462 Bundle0057.v6 (EdenMoment.prices 462) pk462.result = true := by decide +kernel
theorem ok462 : Done EdenMoment.prices 462 := ⟨Bundle0057.v6,pk462,check462⟩

private noncomputable def pk463 : Packet EdenMoment.prices 463 Bundle0057.v7 :=
  witness% EdenMoment.prices 463 Zone57.valid7 Bundle0057.v7
private theorem check463 : test 463 Bundle0057.v7 (EdenMoment.prices 463) pk463.result = true := by decide +kernel
theorem ok463 : Done EdenMoment.prices 463 := ⟨Bundle0057.v7,pk463,check463⟩
theorem ready : Complete prices 460 464 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok460) (EdenMoment.single ok461)) (EdenMoment.merge (EdenMoment.single ok462) (EdenMoment.single ok463)))
end TiltSeg0115
#print axioms TiltSeg0115.ready
