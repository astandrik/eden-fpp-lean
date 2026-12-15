import TiltDB
import TiltImport
import Zone0508
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1016

private noncomputable def pk4064 : Packet EdenMoment.prices 4064 Bundle0508.v0 :=
  witness% EdenMoment.prices 4064 Zone508.valid0 Bundle0508.v0
private theorem check4064 : test 4064 Bundle0508.v0 (EdenMoment.prices 4064) pk4064.result = true := by decide +kernel
theorem ok4064 : Done EdenMoment.prices 4064 := ⟨Bundle0508.v0,pk4064,check4064⟩

private noncomputable def pk4065 : Packet EdenMoment.prices 4065 Bundle0508.v1 :=
  witness% EdenMoment.prices 4065 Zone508.valid1 Bundle0508.v1
private theorem check4065 : test 4065 Bundle0508.v1 (EdenMoment.prices 4065) pk4065.result = true := by decide +kernel
theorem ok4065 : Done EdenMoment.prices 4065 := ⟨Bundle0508.v1,pk4065,check4065⟩

private noncomputable def pk4066 : Packet EdenMoment.prices 4066 Bundle0508.v2 :=
  witness% EdenMoment.prices 4066 Zone508.valid2 Bundle0508.v2
private theorem check4066 : test 4066 Bundle0508.v2 (EdenMoment.prices 4066) pk4066.result = true := by decide +kernel
theorem ok4066 : Done EdenMoment.prices 4066 := ⟨Bundle0508.v2,pk4066,check4066⟩

private noncomputable def pk4067 : Packet EdenMoment.prices 4067 Bundle0508.v3 :=
  witness% EdenMoment.prices 4067 Zone508.valid3 Bundle0508.v3
private theorem check4067 : test 4067 Bundle0508.v3 (EdenMoment.prices 4067) pk4067.result = true := by decide +kernel
theorem ok4067 : Done EdenMoment.prices 4067 := ⟨Bundle0508.v3,pk4067,check4067⟩
theorem ready : Complete prices 4064 4068 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4064) (EdenMoment.single ok4065)) (EdenMoment.merge (EdenMoment.single ok4066) (EdenMoment.single ok4067)))
end TiltSeg1016
#print axioms TiltSeg1016.ready
