import TiltDB
import TiltImport
import Zone0557
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1115

private noncomputable def pk4460 : Packet EdenMoment.prices 4460 Bundle0557.v4 :=
  witness% EdenMoment.prices 4460 Zone557.valid4 Bundle0557.v4
private theorem check4460 : test 4460 Bundle0557.v4 (EdenMoment.prices 4460) pk4460.result = true := by decide +kernel
theorem ok4460 : Done EdenMoment.prices 4460 := ⟨Bundle0557.v4,pk4460,check4460⟩

private noncomputable def pk4461 : Packet EdenMoment.prices 4461 Bundle0557.v5 :=
  witness% EdenMoment.prices 4461 Zone557.valid5 Bundle0557.v5
private theorem check4461 : test 4461 Bundle0557.v5 (EdenMoment.prices 4461) pk4461.result = true := by decide +kernel
theorem ok4461 : Done EdenMoment.prices 4461 := ⟨Bundle0557.v5,pk4461,check4461⟩

private noncomputable def pk4462 : Packet EdenMoment.prices 4462 Bundle0557.v6 :=
  witness% EdenMoment.prices 4462 Zone557.valid6 Bundle0557.v6
private theorem check4462 : test 4462 Bundle0557.v6 (EdenMoment.prices 4462) pk4462.result = true := by decide +kernel
theorem ok4462 : Done EdenMoment.prices 4462 := ⟨Bundle0557.v6,pk4462,check4462⟩

private noncomputable def pk4463 : Packet EdenMoment.prices 4463 Bundle0557.v7 :=
  witness% EdenMoment.prices 4463 Zone557.valid7 Bundle0557.v7
private theorem check4463 : test 4463 Bundle0557.v7 (EdenMoment.prices 4463) pk4463.result = true := by decide +kernel
theorem ok4463 : Done EdenMoment.prices 4463 := ⟨Bundle0557.v7,pk4463,check4463⟩
theorem ready : Complete prices 4460 4464 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4460) (EdenMoment.single ok4461)) (EdenMoment.merge (EdenMoment.single ok4462) (EdenMoment.single ok4463)))
end TiltSeg1115
#print axioms TiltSeg1115.ready
