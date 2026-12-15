import TiltDB
import TiltImport
import Zone0758
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1516

private noncomputable def pk6064 : Packet EdenMoment.prices 6064 Bundle0758.v0 :=
  witness% EdenMoment.prices 6064 Zone758.valid0 Bundle0758.v0
private theorem check6064 : test 6064 Bundle0758.v0 (EdenMoment.prices 6064) pk6064.result = true := by decide +kernel
theorem ok6064 : Done EdenMoment.prices 6064 := ⟨Bundle0758.v0,pk6064,check6064⟩

private noncomputable def pk6065 : Packet EdenMoment.prices 6065 Bundle0758.v1 :=
  witness% EdenMoment.prices 6065 Zone758.valid1 Bundle0758.v1
private theorem check6065 : test 6065 Bundle0758.v1 (EdenMoment.prices 6065) pk6065.result = true := by decide +kernel
theorem ok6065 : Done EdenMoment.prices 6065 := ⟨Bundle0758.v1,pk6065,check6065⟩

private noncomputable def pk6066 : Packet EdenMoment.prices 6066 Bundle0758.v2 :=
  witness% EdenMoment.prices 6066 Zone758.valid2 Bundle0758.v2
private theorem check6066 : test 6066 Bundle0758.v2 (EdenMoment.prices 6066) pk6066.result = true := by decide +kernel
theorem ok6066 : Done EdenMoment.prices 6066 := ⟨Bundle0758.v2,pk6066,check6066⟩

private noncomputable def pk6067 : Packet EdenMoment.prices 6067 Bundle0758.v3 :=
  witness% EdenMoment.prices 6067 Zone758.valid3 Bundle0758.v3
private theorem check6067 : test 6067 Bundle0758.v3 (EdenMoment.prices 6067) pk6067.result = true := by decide +kernel
theorem ok6067 : Done EdenMoment.prices 6067 := ⟨Bundle0758.v3,pk6067,check6067⟩
theorem ready : Complete prices 6064 6068 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6064) (EdenMoment.single ok6065)) (EdenMoment.merge (EdenMoment.single ok6066) (EdenMoment.single ok6067)))
end TiltSeg1516
#print axioms TiltSeg1516.ready
