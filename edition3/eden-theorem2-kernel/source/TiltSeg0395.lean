import TiltDB
import TiltImport
import Zone0197
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0395

private noncomputable def pk1580 : Packet EdenMoment.prices 1580 Bundle0197.v4 :=
  witness% EdenMoment.prices 1580 Zone197.valid4 Bundle0197.v4
private theorem check1580 : test 1580 Bundle0197.v4 (EdenMoment.prices 1580) pk1580.result = true := by decide +kernel
theorem ok1580 : Done EdenMoment.prices 1580 := ⟨Bundle0197.v4,pk1580,check1580⟩

private noncomputable def pk1581 : Packet EdenMoment.prices 1581 Bundle0197.v5 :=
  witness% EdenMoment.prices 1581 Zone197.valid5 Bundle0197.v5
private theorem check1581 : test 1581 Bundle0197.v5 (EdenMoment.prices 1581) pk1581.result = true := by decide +kernel
theorem ok1581 : Done EdenMoment.prices 1581 := ⟨Bundle0197.v5,pk1581,check1581⟩

private noncomputable def pk1582 : Packet EdenMoment.prices 1582 Bundle0197.v6 :=
  witness% EdenMoment.prices 1582 Zone197.valid6 Bundle0197.v6
private theorem check1582 : test 1582 Bundle0197.v6 (EdenMoment.prices 1582) pk1582.result = true := by decide +kernel
theorem ok1582 : Done EdenMoment.prices 1582 := ⟨Bundle0197.v6,pk1582,check1582⟩

private noncomputable def pk1583 : Packet EdenMoment.prices 1583 Bundle0197.v7 :=
  witness% EdenMoment.prices 1583 Zone197.valid7 Bundle0197.v7
private theorem check1583 : test 1583 Bundle0197.v7 (EdenMoment.prices 1583) pk1583.result = true := by decide +kernel
theorem ok1583 : Done EdenMoment.prices 1583 := ⟨Bundle0197.v7,pk1583,check1583⟩
theorem ready : Complete prices 1580 1584 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1580) (EdenMoment.single ok1581)) (EdenMoment.merge (EdenMoment.single ok1582) (EdenMoment.single ok1583)))
end TiltSeg0395
#print axioms TiltSeg0395.ready
