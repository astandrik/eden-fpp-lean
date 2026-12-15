import TiltDB
import TiltImport
import Zone0651
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1302

private noncomputable def pk5208 : Packet EdenMoment.prices 5208 Bundle0651.v0 :=
  witness% EdenMoment.prices 5208 Zone651.valid0 Bundle0651.v0
private theorem check5208 : test 5208 Bundle0651.v0 (EdenMoment.prices 5208) pk5208.result = true := by decide +kernel
theorem ok5208 : Done EdenMoment.prices 5208 := ⟨Bundle0651.v0,pk5208,check5208⟩

private noncomputable def pk5209 : Packet EdenMoment.prices 5209 Bundle0651.v1 :=
  witness% EdenMoment.prices 5209 Zone651.valid1 Bundle0651.v1
private theorem check5209 : test 5209 Bundle0651.v1 (EdenMoment.prices 5209) pk5209.result = true := by decide +kernel
theorem ok5209 : Done EdenMoment.prices 5209 := ⟨Bundle0651.v1,pk5209,check5209⟩

private noncomputable def pk5210 : Packet EdenMoment.prices 5210 Bundle0651.v2 :=
  witness% EdenMoment.prices 5210 Zone651.valid2 Bundle0651.v2
private theorem check5210 : test 5210 Bundle0651.v2 (EdenMoment.prices 5210) pk5210.result = true := by decide +kernel
theorem ok5210 : Done EdenMoment.prices 5210 := ⟨Bundle0651.v2,pk5210,check5210⟩

private noncomputable def pk5211 : Packet EdenMoment.prices 5211 Bundle0651.v3 :=
  witness% EdenMoment.prices 5211 Zone651.valid3 Bundle0651.v3
private theorem check5211 : test 5211 Bundle0651.v3 (EdenMoment.prices 5211) pk5211.result = true := by decide +kernel
theorem ok5211 : Done EdenMoment.prices 5211 := ⟨Bundle0651.v3,pk5211,check5211⟩
theorem ready : Complete prices 5208 5212 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5208) (EdenMoment.single ok5209)) (EdenMoment.merge (EdenMoment.single ok5210) (EdenMoment.single ok5211)))
end TiltSeg1302
#print axioms TiltSeg1302.ready
