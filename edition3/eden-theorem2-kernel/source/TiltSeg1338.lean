import TiltDB
import TiltImport
import Zone0669
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1338

private noncomputable def pk5352 : Packet EdenMoment.prices 5352 Bundle0669.v0 :=
  witness% EdenMoment.prices 5352 Zone669.valid0 Bundle0669.v0
private theorem check5352 : test 5352 Bundle0669.v0 (EdenMoment.prices 5352) pk5352.result = true := by decide +kernel
theorem ok5352 : Done EdenMoment.prices 5352 := ⟨Bundle0669.v0,pk5352,check5352⟩

private noncomputable def pk5353 : Packet EdenMoment.prices 5353 Bundle0669.v1 :=
  witness% EdenMoment.prices 5353 Zone669.valid1 Bundle0669.v1
private theorem check5353 : test 5353 Bundle0669.v1 (EdenMoment.prices 5353) pk5353.result = true := by decide +kernel
theorem ok5353 : Done EdenMoment.prices 5353 := ⟨Bundle0669.v1,pk5353,check5353⟩

private noncomputable def pk5354 : Packet EdenMoment.prices 5354 Bundle0669.v2 :=
  witness% EdenMoment.prices 5354 Zone669.valid2 Bundle0669.v2
private theorem check5354 : test 5354 Bundle0669.v2 (EdenMoment.prices 5354) pk5354.result = true := by decide +kernel
theorem ok5354 : Done EdenMoment.prices 5354 := ⟨Bundle0669.v2,pk5354,check5354⟩

private noncomputable def pk5355 : Packet EdenMoment.prices 5355 Bundle0669.v3 :=
  witness% EdenMoment.prices 5355 Zone669.valid3 Bundle0669.v3
private theorem check5355 : test 5355 Bundle0669.v3 (EdenMoment.prices 5355) pk5355.result = true := by decide +kernel
theorem ok5355 : Done EdenMoment.prices 5355 := ⟨Bundle0669.v3,pk5355,check5355⟩
theorem ready : Complete prices 5352 5356 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5352) (EdenMoment.single ok5353)) (EdenMoment.merge (EdenMoment.single ok5354) (EdenMoment.single ok5355)))
end TiltSeg1338
#print axioms TiltSeg1338.ready
