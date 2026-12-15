import TiltDB
import TiltImport
import Zone0674
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1348

private noncomputable def pk5392 : Packet EdenMoment.prices 5392 Bundle0674.v0 :=
  witness% EdenMoment.prices 5392 Zone674.valid0 Bundle0674.v0
private theorem check5392 : test 5392 Bundle0674.v0 (EdenMoment.prices 5392) pk5392.result = true := by decide +kernel
theorem ok5392 : Done EdenMoment.prices 5392 := ⟨Bundle0674.v0,pk5392,check5392⟩

private noncomputable def pk5393 : Packet EdenMoment.prices 5393 Bundle0674.v1 :=
  witness% EdenMoment.prices 5393 Zone674.valid1 Bundle0674.v1
private theorem check5393 : test 5393 Bundle0674.v1 (EdenMoment.prices 5393) pk5393.result = true := by decide +kernel
theorem ok5393 : Done EdenMoment.prices 5393 := ⟨Bundle0674.v1,pk5393,check5393⟩

private noncomputable def pk5394 : Packet EdenMoment.prices 5394 Bundle0674.v2 :=
  witness% EdenMoment.prices 5394 Zone674.valid2 Bundle0674.v2
private theorem check5394 : test 5394 Bundle0674.v2 (EdenMoment.prices 5394) pk5394.result = true := by decide +kernel
theorem ok5394 : Done EdenMoment.prices 5394 := ⟨Bundle0674.v2,pk5394,check5394⟩

private noncomputable def pk5395 : Packet EdenMoment.prices 5395 Bundle0674.v3 :=
  witness% EdenMoment.prices 5395 Zone674.valid3 Bundle0674.v3
private theorem check5395 : test 5395 Bundle0674.v3 (EdenMoment.prices 5395) pk5395.result = true := by decide +kernel
theorem ok5395 : Done EdenMoment.prices 5395 := ⟨Bundle0674.v3,pk5395,check5395⟩
theorem ready : Complete prices 5392 5396 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5392) (EdenMoment.single ok5393)) (EdenMoment.merge (EdenMoment.single ok5394) (EdenMoment.single ok5395)))
end TiltSeg1348
#print axioms TiltSeg1348.ready
