import TiltDB
import TiltImport
import Zone0022
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0044

private noncomputable def pk176 : Packet EdenMoment.prices 176 Bundle0022.v0 :=
  witness% EdenMoment.prices 176 Zone22.valid0 Bundle0022.v0
private theorem check176 : test 176 Bundle0022.v0 (EdenMoment.prices 176) pk176.result = true := by decide +kernel
theorem ok176 : Done EdenMoment.prices 176 := ⟨Bundle0022.v0,pk176,check176⟩

private noncomputable def pk177 : Packet EdenMoment.prices 177 Bundle0022.v1 :=
  witness% EdenMoment.prices 177 Zone22.valid1 Bundle0022.v1
private theorem check177 : test 177 Bundle0022.v1 (EdenMoment.prices 177) pk177.result = true := by decide +kernel
theorem ok177 : Done EdenMoment.prices 177 := ⟨Bundle0022.v1,pk177,check177⟩

private noncomputable def pk178 : Packet EdenMoment.prices 178 Bundle0022.v2 :=
  witness% EdenMoment.prices 178 Zone22.valid2 Bundle0022.v2
private theorem check178 : test 178 Bundle0022.v2 (EdenMoment.prices 178) pk178.result = true := by decide +kernel
theorem ok178 : Done EdenMoment.prices 178 := ⟨Bundle0022.v2,pk178,check178⟩

private noncomputable def pk179 : Packet EdenMoment.prices 179 Bundle0022.v3 :=
  witness% EdenMoment.prices 179 Zone22.valid3 Bundle0022.v3
private theorem check179 : test 179 Bundle0022.v3 (EdenMoment.prices 179) pk179.result = true := by decide +kernel
theorem ok179 : Done EdenMoment.prices 179 := ⟨Bundle0022.v3,pk179,check179⟩
theorem ready : Complete prices 176 180 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok176) (EdenMoment.single ok177)) (EdenMoment.merge (EdenMoment.single ok178) (EdenMoment.single ok179)))
end TiltSeg0044
#print axioms TiltSeg0044.ready
