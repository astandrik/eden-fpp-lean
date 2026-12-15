import TiltDB
import TiltImport
import Zone0772
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1544

private noncomputable def pk6176 : Packet EdenMoment.prices 6176 Bundle0772.v0 :=
  witness% EdenMoment.prices 6176 Zone772.valid0 Bundle0772.v0
private theorem check6176 : test 6176 Bundle0772.v0 (EdenMoment.prices 6176) pk6176.result = true := by decide +kernel
theorem ok6176 : Done EdenMoment.prices 6176 := ⟨Bundle0772.v0,pk6176,check6176⟩

private noncomputable def pk6177 : Packet EdenMoment.prices 6177 Bundle0772.v1 :=
  witness% EdenMoment.prices 6177 Zone772.valid1 Bundle0772.v1
private theorem check6177 : test 6177 Bundle0772.v1 (EdenMoment.prices 6177) pk6177.result = true := by decide +kernel
theorem ok6177 : Done EdenMoment.prices 6177 := ⟨Bundle0772.v1,pk6177,check6177⟩

private noncomputable def pk6178 : Packet EdenMoment.prices 6178 Bundle0772.v2 :=
  witness% EdenMoment.prices 6178 Zone772.valid2 Bundle0772.v2
private theorem check6178 : test 6178 Bundle0772.v2 (EdenMoment.prices 6178) pk6178.result = true := by decide +kernel
theorem ok6178 : Done EdenMoment.prices 6178 := ⟨Bundle0772.v2,pk6178,check6178⟩

private noncomputable def pk6179 : Packet EdenMoment.prices 6179 Bundle0772.v3 :=
  witness% EdenMoment.prices 6179 Zone772.valid3 Bundle0772.v3
private theorem check6179 : test 6179 Bundle0772.v3 (EdenMoment.prices 6179) pk6179.result = true := by decide +kernel
theorem ok6179 : Done EdenMoment.prices 6179 := ⟨Bundle0772.v3,pk6179,check6179⟩
theorem ready : Complete prices 6176 6180 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6176) (EdenMoment.single ok6177)) (EdenMoment.merge (EdenMoment.single ok6178) (EdenMoment.single ok6179)))
end TiltSeg1544
#print axioms TiltSeg1544.ready
