import TiltDB
import TiltImport
import Zone0676
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1352

private noncomputable def pk5408 : Packet EdenMoment.prices 5408 Bundle0676.v0 :=
  witness% EdenMoment.prices 5408 Zone676.valid0 Bundle0676.v0
private theorem check5408 : test 5408 Bundle0676.v0 (EdenMoment.prices 5408) pk5408.result = true := by decide +kernel
theorem ok5408 : Done EdenMoment.prices 5408 := ⟨Bundle0676.v0,pk5408,check5408⟩

private noncomputable def pk5409 : Packet EdenMoment.prices 5409 Bundle0676.v1 :=
  witness% EdenMoment.prices 5409 Zone676.valid1 Bundle0676.v1
private theorem check5409 : test 5409 Bundle0676.v1 (EdenMoment.prices 5409) pk5409.result = true := by decide +kernel
theorem ok5409 : Done EdenMoment.prices 5409 := ⟨Bundle0676.v1,pk5409,check5409⟩

private noncomputable def pk5410 : Packet EdenMoment.prices 5410 Bundle0676.v2 :=
  witness% EdenMoment.prices 5410 Zone676.valid2 Bundle0676.v2
private theorem check5410 : test 5410 Bundle0676.v2 (EdenMoment.prices 5410) pk5410.result = true := by decide +kernel
theorem ok5410 : Done EdenMoment.prices 5410 := ⟨Bundle0676.v2,pk5410,check5410⟩

private noncomputable def pk5411 : Packet EdenMoment.prices 5411 Bundle0676.v3 :=
  witness% EdenMoment.prices 5411 Zone676.valid3 Bundle0676.v3
private theorem check5411 : test 5411 Bundle0676.v3 (EdenMoment.prices 5411) pk5411.result = true := by decide +kernel
theorem ok5411 : Done EdenMoment.prices 5411 := ⟨Bundle0676.v3,pk5411,check5411⟩
theorem ready : Complete prices 5408 5412 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5408) (EdenMoment.single ok5409)) (EdenMoment.merge (EdenMoment.single ok5410) (EdenMoment.single ok5411)))
end TiltSeg1352
#print axioms TiltSeg1352.ready
