import TiltDB
import TiltImport
import Zone0206
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0413

private noncomputable def pk1652 : Packet EdenMoment.prices 1652 Bundle0206.v4 :=
  witness% EdenMoment.prices 1652 Zone206.valid4 Bundle0206.v4
private theorem check1652 : test 1652 Bundle0206.v4 (EdenMoment.prices 1652) pk1652.result = true := by decide +kernel
theorem ok1652 : Done EdenMoment.prices 1652 := ⟨Bundle0206.v4,pk1652,check1652⟩

private noncomputable def pk1653 : Packet EdenMoment.prices 1653 Bundle0206.v5 :=
  witness% EdenMoment.prices 1653 Zone206.valid5 Bundle0206.v5
private theorem check1653 : test 1653 Bundle0206.v5 (EdenMoment.prices 1653) pk1653.result = true := by decide +kernel
theorem ok1653 : Done EdenMoment.prices 1653 := ⟨Bundle0206.v5,pk1653,check1653⟩

private noncomputable def pk1654 : Packet EdenMoment.prices 1654 Bundle0206.v6 :=
  witness% EdenMoment.prices 1654 Zone206.valid6 Bundle0206.v6
private theorem check1654 : test 1654 Bundle0206.v6 (EdenMoment.prices 1654) pk1654.result = true := by decide +kernel
theorem ok1654 : Done EdenMoment.prices 1654 := ⟨Bundle0206.v6,pk1654,check1654⟩

private noncomputable def pk1655 : Packet EdenMoment.prices 1655 Bundle0206.v7 :=
  witness% EdenMoment.prices 1655 Zone206.valid7 Bundle0206.v7
private theorem check1655 : test 1655 Bundle0206.v7 (EdenMoment.prices 1655) pk1655.result = true := by decide +kernel
theorem ok1655 : Done EdenMoment.prices 1655 := ⟨Bundle0206.v7,pk1655,check1655⟩
theorem ready : Complete prices 1652 1656 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1652) (EdenMoment.single ok1653)) (EdenMoment.merge (EdenMoment.single ok1654) (EdenMoment.single ok1655)))
end TiltSeg0413
#print axioms TiltSeg0413.ready
