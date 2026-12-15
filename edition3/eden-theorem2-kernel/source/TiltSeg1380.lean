import TiltDB
import TiltImport
import Zone0690
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1380

private noncomputable def pk5520 : Packet EdenMoment.prices 5520 Bundle0690.v0 :=
  witness% EdenMoment.prices 5520 Zone690.valid0 Bundle0690.v0
private theorem check5520 : test 5520 Bundle0690.v0 (EdenMoment.prices 5520) pk5520.result = true := by decide +kernel
theorem ok5520 : Done EdenMoment.prices 5520 := ⟨Bundle0690.v0,pk5520,check5520⟩

private noncomputable def pk5521 : Packet EdenMoment.prices 5521 Bundle0690.v1 :=
  witness% EdenMoment.prices 5521 Zone690.valid1 Bundle0690.v1
private theorem check5521 : test 5521 Bundle0690.v1 (EdenMoment.prices 5521) pk5521.result = true := by decide +kernel
theorem ok5521 : Done EdenMoment.prices 5521 := ⟨Bundle0690.v1,pk5521,check5521⟩

private noncomputable def pk5522 : Packet EdenMoment.prices 5522 Bundle0690.v2 :=
  witness% EdenMoment.prices 5522 Zone690.valid2 Bundle0690.v2
private theorem check5522 : test 5522 Bundle0690.v2 (EdenMoment.prices 5522) pk5522.result = true := by decide +kernel
theorem ok5522 : Done EdenMoment.prices 5522 := ⟨Bundle0690.v2,pk5522,check5522⟩

private noncomputable def pk5523 : Packet EdenMoment.prices 5523 Bundle0690.v3 :=
  witness% EdenMoment.prices 5523 Zone690.valid3 Bundle0690.v3
private theorem check5523 : test 5523 Bundle0690.v3 (EdenMoment.prices 5523) pk5523.result = true := by decide +kernel
theorem ok5523 : Done EdenMoment.prices 5523 := ⟨Bundle0690.v3,pk5523,check5523⟩
theorem ready : Complete prices 5520 5524 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5520) (EdenMoment.single ok5521)) (EdenMoment.merge (EdenMoment.single ok5522) (EdenMoment.single ok5523)))
end TiltSeg1380
#print axioms TiltSeg1380.ready
