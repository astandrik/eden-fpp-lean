import TiltDB
import TiltImport
import Zone0570
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1141

private noncomputable def pk4564 : Packet EdenMoment.prices 4564 Bundle0570.v4 :=
  witness% EdenMoment.prices 4564 Zone570.valid4 Bundle0570.v4
private theorem check4564 : test 4564 Bundle0570.v4 (EdenMoment.prices 4564) pk4564.result = true := by decide +kernel
theorem ok4564 : Done EdenMoment.prices 4564 := ⟨Bundle0570.v4,pk4564,check4564⟩

private noncomputable def pk4565 : Packet EdenMoment.prices 4565 Bundle0570.v5 :=
  witness% EdenMoment.prices 4565 Zone570.valid5 Bundle0570.v5
private theorem check4565 : test 4565 Bundle0570.v5 (EdenMoment.prices 4565) pk4565.result = true := by decide +kernel
theorem ok4565 : Done EdenMoment.prices 4565 := ⟨Bundle0570.v5,pk4565,check4565⟩

private noncomputable def pk4566 : Packet EdenMoment.prices 4566 Bundle0570.v6 :=
  witness% EdenMoment.prices 4566 Zone570.valid6 Bundle0570.v6
private theorem check4566 : test 4566 Bundle0570.v6 (EdenMoment.prices 4566) pk4566.result = true := by decide +kernel
theorem ok4566 : Done EdenMoment.prices 4566 := ⟨Bundle0570.v6,pk4566,check4566⟩

private noncomputable def pk4567 : Packet EdenMoment.prices 4567 Bundle0570.v7 :=
  witness% EdenMoment.prices 4567 Zone570.valid7 Bundle0570.v7
private theorem check4567 : test 4567 Bundle0570.v7 (EdenMoment.prices 4567) pk4567.result = true := by decide +kernel
theorem ok4567 : Done EdenMoment.prices 4567 := ⟨Bundle0570.v7,pk4567,check4567⟩
theorem ready : Complete prices 4564 4568 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4564) (EdenMoment.single ok4565)) (EdenMoment.merge (EdenMoment.single ok4566) (EdenMoment.single ok4567)))
end TiltSeg1141
#print axioms TiltSeg1141.ready
