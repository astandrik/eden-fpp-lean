import TiltDB
import TiltImport
import Zone0671
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1342

private noncomputable def pk5368 : Packet EdenMoment.prices 5368 Bundle0671.v0 :=
  witness% EdenMoment.prices 5368 Zone671.valid0 Bundle0671.v0
private theorem check5368 : test 5368 Bundle0671.v0 (EdenMoment.prices 5368) pk5368.result = true := by decide +kernel
theorem ok5368 : Done EdenMoment.prices 5368 := ⟨Bundle0671.v0,pk5368,check5368⟩

private noncomputable def pk5369 : Packet EdenMoment.prices 5369 Bundle0671.v1 :=
  witness% EdenMoment.prices 5369 Zone671.valid1 Bundle0671.v1
private theorem check5369 : test 5369 Bundle0671.v1 (EdenMoment.prices 5369) pk5369.result = true := by decide +kernel
theorem ok5369 : Done EdenMoment.prices 5369 := ⟨Bundle0671.v1,pk5369,check5369⟩

private noncomputable def pk5370 : Packet EdenMoment.prices 5370 Bundle0671.v2 :=
  witness% EdenMoment.prices 5370 Zone671.valid2 Bundle0671.v2
private theorem check5370 : test 5370 Bundle0671.v2 (EdenMoment.prices 5370) pk5370.result = true := by decide +kernel
theorem ok5370 : Done EdenMoment.prices 5370 := ⟨Bundle0671.v2,pk5370,check5370⟩

private noncomputable def pk5371 : Packet EdenMoment.prices 5371 Bundle0671.v3 :=
  witness% EdenMoment.prices 5371 Zone671.valid3 Bundle0671.v3
private theorem check5371 : test 5371 Bundle0671.v3 (EdenMoment.prices 5371) pk5371.result = true := by decide +kernel
theorem ok5371 : Done EdenMoment.prices 5371 := ⟨Bundle0671.v3,pk5371,check5371⟩
theorem ready : Complete prices 5368 5372 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5368) (EdenMoment.single ok5369)) (EdenMoment.merge (EdenMoment.single ok5370) (EdenMoment.single ok5371)))
end TiltSeg1342
#print axioms TiltSeg1342.ready
