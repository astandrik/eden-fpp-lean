import TiltDB
import TiltImport
import Zone0581
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1162

private noncomputable def pk4648 : Packet EdenMoment.prices 4648 Bundle0581.v0 :=
  witness% EdenMoment.prices 4648 Zone581.valid0 Bundle0581.v0
private theorem check4648 : test 4648 Bundle0581.v0 (EdenMoment.prices 4648) pk4648.result = true := by decide +kernel
theorem ok4648 : Done EdenMoment.prices 4648 := ⟨Bundle0581.v0,pk4648,check4648⟩

private noncomputable def pk4649 : Packet EdenMoment.prices 4649 Bundle0581.v1 :=
  witness% EdenMoment.prices 4649 Zone581.valid1 Bundle0581.v1
private theorem check4649 : test 4649 Bundle0581.v1 (EdenMoment.prices 4649) pk4649.result = true := by decide +kernel
theorem ok4649 : Done EdenMoment.prices 4649 := ⟨Bundle0581.v1,pk4649,check4649⟩

private noncomputable def pk4650 : Packet EdenMoment.prices 4650 Bundle0581.v2 :=
  witness% EdenMoment.prices 4650 Zone581.valid2 Bundle0581.v2
private theorem check4650 : test 4650 Bundle0581.v2 (EdenMoment.prices 4650) pk4650.result = true := by decide +kernel
theorem ok4650 : Done EdenMoment.prices 4650 := ⟨Bundle0581.v2,pk4650,check4650⟩

private noncomputable def pk4651 : Packet EdenMoment.prices 4651 Bundle0581.v3 :=
  witness% EdenMoment.prices 4651 Zone581.valid3 Bundle0581.v3
private theorem check4651 : test 4651 Bundle0581.v3 (EdenMoment.prices 4651) pk4651.result = true := by decide +kernel
theorem ok4651 : Done EdenMoment.prices 4651 := ⟨Bundle0581.v3,pk4651,check4651⟩
theorem ready : Complete prices 4648 4652 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4648) (EdenMoment.single ok4649)) (EdenMoment.merge (EdenMoment.single ok4650) (EdenMoment.single ok4651)))
end TiltSeg1162
#print axioms TiltSeg1162.ready
