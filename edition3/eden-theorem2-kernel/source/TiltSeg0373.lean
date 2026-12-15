import TiltDB
import TiltImport
import Zone0186
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0373

private noncomputable def pk1492 : Packet EdenMoment.prices 1492 Bundle0186.v4 :=
  witness% EdenMoment.prices 1492 Zone186.valid4 Bundle0186.v4
private theorem check1492 : test 1492 Bundle0186.v4 (EdenMoment.prices 1492) pk1492.result = true := by decide +kernel
theorem ok1492 : Done EdenMoment.prices 1492 := ⟨Bundle0186.v4,pk1492,check1492⟩

private noncomputable def pk1493 : Packet EdenMoment.prices 1493 Bundle0186.v5 :=
  witness% EdenMoment.prices 1493 Zone186.valid5 Bundle0186.v5
private theorem check1493 : test 1493 Bundle0186.v5 (EdenMoment.prices 1493) pk1493.result = true := by decide +kernel
theorem ok1493 : Done EdenMoment.prices 1493 := ⟨Bundle0186.v5,pk1493,check1493⟩

private noncomputable def pk1494 : Packet EdenMoment.prices 1494 Bundle0186.v6 :=
  witness% EdenMoment.prices 1494 Zone186.valid6 Bundle0186.v6
private theorem check1494 : test 1494 Bundle0186.v6 (EdenMoment.prices 1494) pk1494.result = true := by decide +kernel
theorem ok1494 : Done EdenMoment.prices 1494 := ⟨Bundle0186.v6,pk1494,check1494⟩

private noncomputable def pk1495 : Packet EdenMoment.prices 1495 Bundle0186.v7 :=
  witness% EdenMoment.prices 1495 Zone186.valid7 Bundle0186.v7
private theorem check1495 : test 1495 Bundle0186.v7 (EdenMoment.prices 1495) pk1495.result = true := by decide +kernel
theorem ok1495 : Done EdenMoment.prices 1495 := ⟨Bundle0186.v7,pk1495,check1495⟩
theorem ready : Complete prices 1492 1496 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1492) (EdenMoment.single ok1493)) (EdenMoment.merge (EdenMoment.single ok1494) (EdenMoment.single ok1495)))
end TiltSeg0373
#print axioms TiltSeg0373.ready
