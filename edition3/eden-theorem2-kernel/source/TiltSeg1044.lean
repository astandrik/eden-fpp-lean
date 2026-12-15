import TiltDB
import TiltImport
import Zone0522
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1044

private noncomputable def pk4176 : Packet EdenMoment.prices 4176 Bundle0522.v0 :=
  witness% EdenMoment.prices 4176 Zone522.valid0 Bundle0522.v0
private theorem check4176 : test 4176 Bundle0522.v0 (EdenMoment.prices 4176) pk4176.result = true := by decide +kernel
theorem ok4176 : Done EdenMoment.prices 4176 := ⟨Bundle0522.v0,pk4176,check4176⟩

private noncomputable def pk4177 : Packet EdenMoment.prices 4177 Bundle0522.v1 :=
  witness% EdenMoment.prices 4177 Zone522.valid1 Bundle0522.v1
private theorem check4177 : test 4177 Bundle0522.v1 (EdenMoment.prices 4177) pk4177.result = true := by decide +kernel
theorem ok4177 : Done EdenMoment.prices 4177 := ⟨Bundle0522.v1,pk4177,check4177⟩

private noncomputable def pk4178 : Packet EdenMoment.prices 4178 Bundle0522.v2 :=
  witness% EdenMoment.prices 4178 Zone522.valid2 Bundle0522.v2
private theorem check4178 : test 4178 Bundle0522.v2 (EdenMoment.prices 4178) pk4178.result = true := by decide +kernel
theorem ok4178 : Done EdenMoment.prices 4178 := ⟨Bundle0522.v2,pk4178,check4178⟩

private noncomputable def pk4179 : Packet EdenMoment.prices 4179 Bundle0522.v3 :=
  witness% EdenMoment.prices 4179 Zone522.valid3 Bundle0522.v3
private theorem check4179 : test 4179 Bundle0522.v3 (EdenMoment.prices 4179) pk4179.result = true := by decide +kernel
theorem ok4179 : Done EdenMoment.prices 4179 := ⟨Bundle0522.v3,pk4179,check4179⟩
theorem ready : Complete prices 4176 4180 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4176) (EdenMoment.single ok4177)) (EdenMoment.merge (EdenMoment.single ok4178) (EdenMoment.single ok4179)))
end TiltSeg1044
#print axioms TiltSeg1044.ready
