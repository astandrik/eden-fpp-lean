import TiltDB
import TiltImport
import Zone0556
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1112

private noncomputable def pk4448 : Packet EdenMoment.prices 4448 Bundle0556.v0 :=
  witness% EdenMoment.prices 4448 Zone556.valid0 Bundle0556.v0
private theorem check4448 : test 4448 Bundle0556.v0 (EdenMoment.prices 4448) pk4448.result = true := by decide +kernel
theorem ok4448 : Done EdenMoment.prices 4448 := ⟨Bundle0556.v0,pk4448,check4448⟩

private noncomputable def pk4449 : Packet EdenMoment.prices 4449 Bundle0556.v1 :=
  witness% EdenMoment.prices 4449 Zone556.valid1 Bundle0556.v1
private theorem check4449 : test 4449 Bundle0556.v1 (EdenMoment.prices 4449) pk4449.result = true := by decide +kernel
theorem ok4449 : Done EdenMoment.prices 4449 := ⟨Bundle0556.v1,pk4449,check4449⟩

private noncomputable def pk4450 : Packet EdenMoment.prices 4450 Bundle0556.v2 :=
  witness% EdenMoment.prices 4450 Zone556.valid2 Bundle0556.v2
private theorem check4450 : test 4450 Bundle0556.v2 (EdenMoment.prices 4450) pk4450.result = true := by decide +kernel
theorem ok4450 : Done EdenMoment.prices 4450 := ⟨Bundle0556.v2,pk4450,check4450⟩

private noncomputable def pk4451 : Packet EdenMoment.prices 4451 Bundle0556.v3 :=
  witness% EdenMoment.prices 4451 Zone556.valid3 Bundle0556.v3
private theorem check4451 : test 4451 Bundle0556.v3 (EdenMoment.prices 4451) pk4451.result = true := by decide +kernel
theorem ok4451 : Done EdenMoment.prices 4451 := ⟨Bundle0556.v3,pk4451,check4451⟩
theorem ready : Complete prices 4448 4452 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4448) (EdenMoment.single ok4449)) (EdenMoment.merge (EdenMoment.single ok4450) (EdenMoment.single ok4451)))
end TiltSeg1112
#print axioms TiltSeg1112.ready
