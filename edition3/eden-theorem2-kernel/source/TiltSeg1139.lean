import TiltDB
import TiltImport
import Zone0569
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1139

private noncomputable def pk4556 : Packet EdenMoment.prices 4556 Bundle0569.v4 :=
  witness% EdenMoment.prices 4556 Zone569.valid4 Bundle0569.v4
private theorem check4556 : test 4556 Bundle0569.v4 (EdenMoment.prices 4556) pk4556.result = true := by decide +kernel
theorem ok4556 : Done EdenMoment.prices 4556 := ⟨Bundle0569.v4,pk4556,check4556⟩

private noncomputable def pk4557 : Packet EdenMoment.prices 4557 Bundle0569.v5 :=
  witness% EdenMoment.prices 4557 Zone569.valid5 Bundle0569.v5
private theorem check4557 : test 4557 Bundle0569.v5 (EdenMoment.prices 4557) pk4557.result = true := by decide +kernel
theorem ok4557 : Done EdenMoment.prices 4557 := ⟨Bundle0569.v5,pk4557,check4557⟩

private noncomputable def pk4558 : Packet EdenMoment.prices 4558 Bundle0569.v6 :=
  witness% EdenMoment.prices 4558 Zone569.valid6 Bundle0569.v6
private theorem check4558 : test 4558 Bundle0569.v6 (EdenMoment.prices 4558) pk4558.result = true := by decide +kernel
theorem ok4558 : Done EdenMoment.prices 4558 := ⟨Bundle0569.v6,pk4558,check4558⟩

private noncomputable def pk4559 : Packet EdenMoment.prices 4559 Bundle0569.v7 :=
  witness% EdenMoment.prices 4559 Zone569.valid7 Bundle0569.v7
private theorem check4559 : test 4559 Bundle0569.v7 (EdenMoment.prices 4559) pk4559.result = true := by decide +kernel
theorem ok4559 : Done EdenMoment.prices 4559 := ⟨Bundle0569.v7,pk4559,check4559⟩
theorem ready : Complete prices 4556 4560 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4556) (EdenMoment.single ok4557)) (EdenMoment.merge (EdenMoment.single ok4558) (EdenMoment.single ok4559)))
end TiltSeg1139
#print axioms TiltSeg1139.ready
