import TiltDB
import TiltImport
import Zone0656
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1312

private noncomputable def pk5248 : Packet EdenMoment.prices 5248 Bundle0656.v0 :=
  witness% EdenMoment.prices 5248 Zone656.valid0 Bundle0656.v0
private theorem check5248 : test 5248 Bundle0656.v0 (EdenMoment.prices 5248) pk5248.result = true := by decide +kernel
theorem ok5248 : Done EdenMoment.prices 5248 := ⟨Bundle0656.v0,pk5248,check5248⟩

private noncomputable def pk5249 : Packet EdenMoment.prices 5249 Bundle0656.v1 :=
  witness% EdenMoment.prices 5249 Zone656.valid1 Bundle0656.v1
private theorem check5249 : test 5249 Bundle0656.v1 (EdenMoment.prices 5249) pk5249.result = true := by decide +kernel
theorem ok5249 : Done EdenMoment.prices 5249 := ⟨Bundle0656.v1,pk5249,check5249⟩

private noncomputable def pk5250 : Packet EdenMoment.prices 5250 Bundle0656.v2 :=
  witness% EdenMoment.prices 5250 Zone656.valid2 Bundle0656.v2
private theorem check5250 : test 5250 Bundle0656.v2 (EdenMoment.prices 5250) pk5250.result = true := by decide +kernel
theorem ok5250 : Done EdenMoment.prices 5250 := ⟨Bundle0656.v2,pk5250,check5250⟩

private noncomputable def pk5251 : Packet EdenMoment.prices 5251 Bundle0656.v3 :=
  witness% EdenMoment.prices 5251 Zone656.valid3 Bundle0656.v3
private theorem check5251 : test 5251 Bundle0656.v3 (EdenMoment.prices 5251) pk5251.result = true := by decide +kernel
theorem ok5251 : Done EdenMoment.prices 5251 := ⟨Bundle0656.v3,pk5251,check5251⟩
theorem ready : Complete prices 5248 5252 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5248) (EdenMoment.single ok5249)) (EdenMoment.merge (EdenMoment.single ok5250) (EdenMoment.single ok5251)))
end TiltSeg1312
#print axioms TiltSeg1312.ready
