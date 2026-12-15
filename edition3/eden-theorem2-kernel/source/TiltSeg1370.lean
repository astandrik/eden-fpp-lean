import TiltDB
import TiltImport
import Zone0685
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1370

private noncomputable def pk5480 : Packet EdenMoment.prices 5480 Bundle0685.v0 :=
  witness% EdenMoment.prices 5480 Zone685.valid0 Bundle0685.v0
private theorem check5480 : test 5480 Bundle0685.v0 (EdenMoment.prices 5480) pk5480.result = true := by decide +kernel
theorem ok5480 : Done EdenMoment.prices 5480 := ⟨Bundle0685.v0,pk5480,check5480⟩

private noncomputable def pk5481 : Packet EdenMoment.prices 5481 Bundle0685.v1 :=
  witness% EdenMoment.prices 5481 Zone685.valid1 Bundle0685.v1
private theorem check5481 : test 5481 Bundle0685.v1 (EdenMoment.prices 5481) pk5481.result = true := by decide +kernel
theorem ok5481 : Done EdenMoment.prices 5481 := ⟨Bundle0685.v1,pk5481,check5481⟩

private noncomputable def pk5482 : Packet EdenMoment.prices 5482 Bundle0685.v2 :=
  witness% EdenMoment.prices 5482 Zone685.valid2 Bundle0685.v2
private theorem check5482 : test 5482 Bundle0685.v2 (EdenMoment.prices 5482) pk5482.result = true := by decide +kernel
theorem ok5482 : Done EdenMoment.prices 5482 := ⟨Bundle0685.v2,pk5482,check5482⟩

private noncomputable def pk5483 : Packet EdenMoment.prices 5483 Bundle0685.v3 :=
  witness% EdenMoment.prices 5483 Zone685.valid3 Bundle0685.v3
private theorem check5483 : test 5483 Bundle0685.v3 (EdenMoment.prices 5483) pk5483.result = true := by decide +kernel
theorem ok5483 : Done EdenMoment.prices 5483 := ⟨Bundle0685.v3,pk5483,check5483⟩
theorem ready : Complete prices 5480 5484 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5480) (EdenMoment.single ok5481)) (EdenMoment.merge (EdenMoment.single ok5482) (EdenMoment.single ok5483)))
end TiltSeg1370
#print axioms TiltSeg1370.ready
