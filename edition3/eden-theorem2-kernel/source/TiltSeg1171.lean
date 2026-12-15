import TiltDB
import TiltImport
import Zone0585
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1171

private noncomputable def pk4684 : Packet EdenMoment.prices 4684 Bundle0585.v4 :=
  witness% EdenMoment.prices 4684 Zone585.valid4 Bundle0585.v4
private theorem check4684 : test 4684 Bundle0585.v4 (EdenMoment.prices 4684) pk4684.result = true := by decide +kernel
theorem ok4684 : Done EdenMoment.prices 4684 := ⟨Bundle0585.v4,pk4684,check4684⟩

private noncomputable def pk4685 : Packet EdenMoment.prices 4685 Bundle0585.v5 :=
  witness% EdenMoment.prices 4685 Zone585.valid5 Bundle0585.v5
private theorem check4685 : test 4685 Bundle0585.v5 (EdenMoment.prices 4685) pk4685.result = true := by decide +kernel
theorem ok4685 : Done EdenMoment.prices 4685 := ⟨Bundle0585.v5,pk4685,check4685⟩

private noncomputable def pk4686 : Packet EdenMoment.prices 4686 Bundle0585.v6 :=
  witness% EdenMoment.prices 4686 Zone585.valid6 Bundle0585.v6
private theorem check4686 : test 4686 Bundle0585.v6 (EdenMoment.prices 4686) pk4686.result = true := by decide +kernel
theorem ok4686 : Done EdenMoment.prices 4686 := ⟨Bundle0585.v6,pk4686,check4686⟩

private noncomputable def pk4687 : Packet EdenMoment.prices 4687 Bundle0585.v7 :=
  witness% EdenMoment.prices 4687 Zone585.valid7 Bundle0585.v7
private theorem check4687 : test 4687 Bundle0585.v7 (EdenMoment.prices 4687) pk4687.result = true := by decide +kernel
theorem ok4687 : Done EdenMoment.prices 4687 := ⟨Bundle0585.v7,pk4687,check4687⟩
theorem ready : Complete prices 4684 4688 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4684) (EdenMoment.single ok4685)) (EdenMoment.merge (EdenMoment.single ok4686) (EdenMoment.single ok4687)))
end TiltSeg1171
#print axioms TiltSeg1171.ready
