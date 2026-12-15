import TiltDB
import TiltImport
import Zone0714
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1429

private noncomputable def pk5716 : Packet EdenMoment.prices 5716 Bundle0714.v4 :=
  witness% EdenMoment.prices 5716 Zone714.valid4 Bundle0714.v4
private theorem check5716 : test 5716 Bundle0714.v4 (EdenMoment.prices 5716) pk5716.result = true := by decide +kernel
theorem ok5716 : Done EdenMoment.prices 5716 := ⟨Bundle0714.v4,pk5716,check5716⟩

private noncomputable def pk5717 : Packet EdenMoment.prices 5717 Bundle0714.v5 :=
  witness% EdenMoment.prices 5717 Zone714.valid5 Bundle0714.v5
private theorem check5717 : test 5717 Bundle0714.v5 (EdenMoment.prices 5717) pk5717.result = true := by decide +kernel
theorem ok5717 : Done EdenMoment.prices 5717 := ⟨Bundle0714.v5,pk5717,check5717⟩

private noncomputable def pk5718 : Packet EdenMoment.prices 5718 Bundle0714.v6 :=
  witness% EdenMoment.prices 5718 Zone714.valid6 Bundle0714.v6
private theorem check5718 : test 5718 Bundle0714.v6 (EdenMoment.prices 5718) pk5718.result = true := by decide +kernel
theorem ok5718 : Done EdenMoment.prices 5718 := ⟨Bundle0714.v6,pk5718,check5718⟩

private noncomputable def pk5719 : Packet EdenMoment.prices 5719 Bundle0714.v7 :=
  witness% EdenMoment.prices 5719 Zone714.valid7 Bundle0714.v7
private theorem check5719 : test 5719 Bundle0714.v7 (EdenMoment.prices 5719) pk5719.result = true := by decide +kernel
theorem ok5719 : Done EdenMoment.prices 5719 := ⟨Bundle0714.v7,pk5719,check5719⟩
theorem ready : Complete prices 5716 5720 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5716) (EdenMoment.single ok5717)) (EdenMoment.merge (EdenMoment.single ok5718) (EdenMoment.single ok5719)))
end TiltSeg1429
#print axioms TiltSeg1429.ready
