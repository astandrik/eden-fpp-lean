import TiltDB
import TiltImport
import Zone0258
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0516

private noncomputable def pk2064 : Packet EdenMoment.prices 2064 Bundle0258.v0 :=
  witness% EdenMoment.prices 2064 Zone258.valid0 Bundle0258.v0
private theorem check2064 : test 2064 Bundle0258.v0 (EdenMoment.prices 2064) pk2064.result = true := by decide +kernel
theorem ok2064 : Done EdenMoment.prices 2064 := ⟨Bundle0258.v0,pk2064,check2064⟩

private noncomputable def pk2065 : Packet EdenMoment.prices 2065 Bundle0258.v1 :=
  witness% EdenMoment.prices 2065 Zone258.valid1 Bundle0258.v1
private theorem check2065 : test 2065 Bundle0258.v1 (EdenMoment.prices 2065) pk2065.result = true := by decide +kernel
theorem ok2065 : Done EdenMoment.prices 2065 := ⟨Bundle0258.v1,pk2065,check2065⟩

private noncomputable def pk2066 : Packet EdenMoment.prices 2066 Bundle0258.v2 :=
  witness% EdenMoment.prices 2066 Zone258.valid2 Bundle0258.v2
private theorem check2066 : test 2066 Bundle0258.v2 (EdenMoment.prices 2066) pk2066.result = true := by decide +kernel
theorem ok2066 : Done EdenMoment.prices 2066 := ⟨Bundle0258.v2,pk2066,check2066⟩

private noncomputable def pk2067 : Packet EdenMoment.prices 2067 Bundle0258.v3 :=
  witness% EdenMoment.prices 2067 Zone258.valid3 Bundle0258.v3
private theorem check2067 : test 2067 Bundle0258.v3 (EdenMoment.prices 2067) pk2067.result = true := by decide +kernel
theorem ok2067 : Done EdenMoment.prices 2067 := ⟨Bundle0258.v3,pk2067,check2067⟩
theorem ready : Complete prices 2064 2068 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2064) (EdenMoment.single ok2065)) (EdenMoment.merge (EdenMoment.single ok2066) (EdenMoment.single ok2067)))
end TiltSeg0516
#print axioms TiltSeg0516.ready
