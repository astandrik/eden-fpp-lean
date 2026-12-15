import TiltDB
import TiltImport
import Zone0272
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0544

private noncomputable def pk2176 : Packet EdenMoment.prices 2176 Bundle0272.v0 :=
  witness% EdenMoment.prices 2176 Zone272.valid0 Bundle0272.v0
private theorem check2176 : test 2176 Bundle0272.v0 (EdenMoment.prices 2176) pk2176.result = true := by decide +kernel
theorem ok2176 : Done EdenMoment.prices 2176 := ⟨Bundle0272.v0,pk2176,check2176⟩

private noncomputable def pk2177 : Packet EdenMoment.prices 2177 Bundle0272.v1 :=
  witness% EdenMoment.prices 2177 Zone272.valid1 Bundle0272.v1
private theorem check2177 : test 2177 Bundle0272.v1 (EdenMoment.prices 2177) pk2177.result = true := by decide +kernel
theorem ok2177 : Done EdenMoment.prices 2177 := ⟨Bundle0272.v1,pk2177,check2177⟩

private noncomputable def pk2178 : Packet EdenMoment.prices 2178 Bundle0272.v2 :=
  witness% EdenMoment.prices 2178 Zone272.valid2 Bundle0272.v2
private theorem check2178 : test 2178 Bundle0272.v2 (EdenMoment.prices 2178) pk2178.result = true := by decide +kernel
theorem ok2178 : Done EdenMoment.prices 2178 := ⟨Bundle0272.v2,pk2178,check2178⟩

private noncomputable def pk2179 : Packet EdenMoment.prices 2179 Bundle0272.v3 :=
  witness% EdenMoment.prices 2179 Zone272.valid3 Bundle0272.v3
private theorem check2179 : test 2179 Bundle0272.v3 (EdenMoment.prices 2179) pk2179.result = true := by decide +kernel
theorem ok2179 : Done EdenMoment.prices 2179 := ⟨Bundle0272.v3,pk2179,check2179⟩
theorem ready : Complete prices 2176 2180 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2176) (EdenMoment.single ok2177)) (EdenMoment.merge (EdenMoment.single ok2178) (EdenMoment.single ok2179)))
end TiltSeg0544
#print axioms TiltSeg0544.ready
