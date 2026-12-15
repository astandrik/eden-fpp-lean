import TiltDB
import TiltImport
import Zone0205
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0411

private noncomputable def pk1644 : Packet EdenMoment.prices 1644 Bundle0205.v4 :=
  witness% EdenMoment.prices 1644 Zone205.valid4 Bundle0205.v4
private theorem check1644 : test 1644 Bundle0205.v4 (EdenMoment.prices 1644) pk1644.result = true := by decide +kernel
theorem ok1644 : Done EdenMoment.prices 1644 := ⟨Bundle0205.v4,pk1644,check1644⟩

private noncomputable def pk1645 : Packet EdenMoment.prices 1645 Bundle0205.v5 :=
  witness% EdenMoment.prices 1645 Zone205.valid5 Bundle0205.v5
private theorem check1645 : test 1645 Bundle0205.v5 (EdenMoment.prices 1645) pk1645.result = true := by decide +kernel
theorem ok1645 : Done EdenMoment.prices 1645 := ⟨Bundle0205.v5,pk1645,check1645⟩

private noncomputable def pk1646 : Packet EdenMoment.prices 1646 Bundle0205.v6 :=
  witness% EdenMoment.prices 1646 Zone205.valid6 Bundle0205.v6
private theorem check1646 : test 1646 Bundle0205.v6 (EdenMoment.prices 1646) pk1646.result = true := by decide +kernel
theorem ok1646 : Done EdenMoment.prices 1646 := ⟨Bundle0205.v6,pk1646,check1646⟩

private noncomputable def pk1647 : Packet EdenMoment.prices 1647 Bundle0205.v7 :=
  witness% EdenMoment.prices 1647 Zone205.valid7 Bundle0205.v7
private theorem check1647 : test 1647 Bundle0205.v7 (EdenMoment.prices 1647) pk1647.result = true := by decide +kernel
theorem ok1647 : Done EdenMoment.prices 1647 := ⟨Bundle0205.v7,pk1647,check1647⟩
theorem ready : Complete prices 1644 1648 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1644) (EdenMoment.single ok1645)) (EdenMoment.merge (EdenMoment.single ok1646) (EdenMoment.single ok1647)))
end TiltSeg0411
#print axioms TiltSeg0411.ready
