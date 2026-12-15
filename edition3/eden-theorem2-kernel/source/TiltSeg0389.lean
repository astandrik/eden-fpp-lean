import TiltDB
import TiltImport
import Zone0194
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0389

private noncomputable def pk1556 : Packet EdenMoment.prices 1556 Bundle0194.v4 :=
  witness% EdenMoment.prices 1556 Zone194.valid4 Bundle0194.v4
private theorem check1556 : test 1556 Bundle0194.v4 (EdenMoment.prices 1556) pk1556.result = true := by decide +kernel
theorem ok1556 : Done EdenMoment.prices 1556 := ⟨Bundle0194.v4,pk1556,check1556⟩

private noncomputable def pk1557 : Packet EdenMoment.prices 1557 Bundle0194.v5 :=
  witness% EdenMoment.prices 1557 Zone194.valid5 Bundle0194.v5
private theorem check1557 : test 1557 Bundle0194.v5 (EdenMoment.prices 1557) pk1557.result = true := by decide +kernel
theorem ok1557 : Done EdenMoment.prices 1557 := ⟨Bundle0194.v5,pk1557,check1557⟩

private noncomputable def pk1558 : Packet EdenMoment.prices 1558 Bundle0194.v6 :=
  witness% EdenMoment.prices 1558 Zone194.valid6 Bundle0194.v6
private theorem check1558 : test 1558 Bundle0194.v6 (EdenMoment.prices 1558) pk1558.result = true := by decide +kernel
theorem ok1558 : Done EdenMoment.prices 1558 := ⟨Bundle0194.v6,pk1558,check1558⟩

private noncomputable def pk1559 : Packet EdenMoment.prices 1559 Bundle0194.v7 :=
  witness% EdenMoment.prices 1559 Zone194.valid7 Bundle0194.v7
private theorem check1559 : test 1559 Bundle0194.v7 (EdenMoment.prices 1559) pk1559.result = true := by decide +kernel
theorem ok1559 : Done EdenMoment.prices 1559 := ⟨Bundle0194.v7,pk1559,check1559⟩
theorem ready : Complete prices 1556 1560 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1556) (EdenMoment.single ok1557)) (EdenMoment.merge (EdenMoment.single ok1558) (EdenMoment.single ok1559)))
end TiltSeg0389
#print axioms TiltSeg0389.ready
