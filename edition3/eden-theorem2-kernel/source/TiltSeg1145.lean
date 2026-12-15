import TiltDB
import TiltImport
import Zone0572
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1145

private noncomputable def pk4580 : Packet EdenMoment.prices 4580 Bundle0572.v4 :=
  witness% EdenMoment.prices 4580 Zone572.valid4 Bundle0572.v4
private theorem check4580 : test 4580 Bundle0572.v4 (EdenMoment.prices 4580) pk4580.result = true := by decide +kernel
theorem ok4580 : Done EdenMoment.prices 4580 := ⟨Bundle0572.v4,pk4580,check4580⟩

private noncomputable def pk4581 : Packet EdenMoment.prices 4581 Bundle0572.v5 :=
  witness% EdenMoment.prices 4581 Zone572.valid5 Bundle0572.v5
private theorem check4581 : test 4581 Bundle0572.v5 (EdenMoment.prices 4581) pk4581.result = true := by decide +kernel
theorem ok4581 : Done EdenMoment.prices 4581 := ⟨Bundle0572.v5,pk4581,check4581⟩

private noncomputable def pk4582 : Packet EdenMoment.prices 4582 Bundle0572.v6 :=
  witness% EdenMoment.prices 4582 Zone572.valid6 Bundle0572.v6
private theorem check4582 : test 4582 Bundle0572.v6 (EdenMoment.prices 4582) pk4582.result = true := by decide +kernel
theorem ok4582 : Done EdenMoment.prices 4582 := ⟨Bundle0572.v6,pk4582,check4582⟩

private noncomputable def pk4583 : Packet EdenMoment.prices 4583 Bundle0572.v7 :=
  witness% EdenMoment.prices 4583 Zone572.valid7 Bundle0572.v7
private theorem check4583 : test 4583 Bundle0572.v7 (EdenMoment.prices 4583) pk4583.result = true := by decide +kernel
theorem ok4583 : Done EdenMoment.prices 4583 := ⟨Bundle0572.v7,pk4583,check4583⟩
theorem ready : Complete prices 4580 4584 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4580) (EdenMoment.single ok4581)) (EdenMoment.merge (EdenMoment.single ok4582) (EdenMoment.single ok4583)))
end TiltSeg1145
#print axioms TiltSeg1145.ready
