import TiltDB
import TiltImport
import Zone0686
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1373

private noncomputable def pk5492 : Packet EdenMoment.prices 5492 Bundle0686.v4 :=
  witness% EdenMoment.prices 5492 Zone686.valid4 Bundle0686.v4
private theorem check5492 : test 5492 Bundle0686.v4 (EdenMoment.prices 5492) pk5492.result = true := by decide +kernel
theorem ok5492 : Done EdenMoment.prices 5492 := ⟨Bundle0686.v4,pk5492,check5492⟩

private noncomputable def pk5493 : Packet EdenMoment.prices 5493 Bundle0686.v5 :=
  witness% EdenMoment.prices 5493 Zone686.valid5 Bundle0686.v5
private theorem check5493 : test 5493 Bundle0686.v5 (EdenMoment.prices 5493) pk5493.result = true := by decide +kernel
theorem ok5493 : Done EdenMoment.prices 5493 := ⟨Bundle0686.v5,pk5493,check5493⟩

private noncomputable def pk5494 : Packet EdenMoment.prices 5494 Bundle0686.v6 :=
  witness% EdenMoment.prices 5494 Zone686.valid6 Bundle0686.v6
private theorem check5494 : test 5494 Bundle0686.v6 (EdenMoment.prices 5494) pk5494.result = true := by decide +kernel
theorem ok5494 : Done EdenMoment.prices 5494 := ⟨Bundle0686.v6,pk5494,check5494⟩

private noncomputable def pk5495 : Packet EdenMoment.prices 5495 Bundle0686.v7 :=
  witness% EdenMoment.prices 5495 Zone686.valid7 Bundle0686.v7
private theorem check5495 : test 5495 Bundle0686.v7 (EdenMoment.prices 5495) pk5495.result = true := by decide +kernel
theorem ok5495 : Done EdenMoment.prices 5495 := ⟨Bundle0686.v7,pk5495,check5495⟩
theorem ready : Complete prices 5492 5496 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5492) (EdenMoment.single ok5493)) (EdenMoment.merge (EdenMoment.single ok5494) (EdenMoment.single ok5495)))
end TiltSeg1373
#print axioms TiltSeg1373.ready
