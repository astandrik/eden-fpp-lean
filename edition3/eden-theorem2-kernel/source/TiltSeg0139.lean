import TiltDB
import TiltImport
import Zone0069
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0139

private noncomputable def pk556 : Packet EdenMoment.prices 556 Bundle0069.v4 :=
  witness% EdenMoment.prices 556 Zone69.valid4 Bundle0069.v4
private theorem check556 : test 556 Bundle0069.v4 (EdenMoment.prices 556) pk556.result = true := by decide +kernel
theorem ok556 : Done EdenMoment.prices 556 := ⟨Bundle0069.v4,pk556,check556⟩

private noncomputable def pk557 : Packet EdenMoment.prices 557 Bundle0069.v5 :=
  witness% EdenMoment.prices 557 Zone69.valid5 Bundle0069.v5
private theorem check557 : test 557 Bundle0069.v5 (EdenMoment.prices 557) pk557.result = true := by decide +kernel
theorem ok557 : Done EdenMoment.prices 557 := ⟨Bundle0069.v5,pk557,check557⟩

private noncomputable def pk558 : Packet EdenMoment.prices 558 Bundle0069.v6 :=
  witness% EdenMoment.prices 558 Zone69.valid6 Bundle0069.v6
private theorem check558 : test 558 Bundle0069.v6 (EdenMoment.prices 558) pk558.result = true := by decide +kernel
theorem ok558 : Done EdenMoment.prices 558 := ⟨Bundle0069.v6,pk558,check558⟩

private noncomputable def pk559 : Packet EdenMoment.prices 559 Bundle0069.v7 :=
  witness% EdenMoment.prices 559 Zone69.valid7 Bundle0069.v7
private theorem check559 : test 559 Bundle0069.v7 (EdenMoment.prices 559) pk559.result = true := by decide +kernel
theorem ok559 : Done EdenMoment.prices 559 := ⟨Bundle0069.v7,pk559,check559⟩
theorem ready : Complete prices 556 560 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok556) (EdenMoment.single ok557)) (EdenMoment.merge (EdenMoment.single ok558) (EdenMoment.single ok559)))
end TiltSeg0139
#print axioms TiltSeg0139.ready
