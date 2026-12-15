import TiltDB
import TiltImport
import Zone0214
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0429

private noncomputable def pk1716 : Packet EdenMoment.prices 1716 Bundle0214.v4 :=
  witness% EdenMoment.prices 1716 Zone214.valid4 Bundle0214.v4
private theorem check1716 : test 1716 Bundle0214.v4 (EdenMoment.prices 1716) pk1716.result = true := by decide +kernel
theorem ok1716 : Done EdenMoment.prices 1716 := ⟨Bundle0214.v4,pk1716,check1716⟩

private noncomputable def pk1717 : Packet EdenMoment.prices 1717 Bundle0214.v5 :=
  witness% EdenMoment.prices 1717 Zone214.valid5 Bundle0214.v5
private theorem check1717 : test 1717 Bundle0214.v5 (EdenMoment.prices 1717) pk1717.result = true := by decide +kernel
theorem ok1717 : Done EdenMoment.prices 1717 := ⟨Bundle0214.v5,pk1717,check1717⟩

private noncomputable def pk1718 : Packet EdenMoment.prices 1718 Bundle0214.v6 :=
  witness% EdenMoment.prices 1718 Zone214.valid6 Bundle0214.v6
private theorem check1718 : test 1718 Bundle0214.v6 (EdenMoment.prices 1718) pk1718.result = true := by decide +kernel
theorem ok1718 : Done EdenMoment.prices 1718 := ⟨Bundle0214.v6,pk1718,check1718⟩

private noncomputable def pk1719 : Packet EdenMoment.prices 1719 Bundle0214.v7 :=
  witness% EdenMoment.prices 1719 Zone214.valid7 Bundle0214.v7
private theorem check1719 : test 1719 Bundle0214.v7 (EdenMoment.prices 1719) pk1719.result = true := by decide +kernel
theorem ok1719 : Done EdenMoment.prices 1719 := ⟨Bundle0214.v7,pk1719,check1719⟩
theorem ready : Complete prices 1716 1720 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1716) (EdenMoment.single ok1717)) (EdenMoment.merge (EdenMoment.single ok1718) (EdenMoment.single ok1719)))
end TiltSeg0429
#print axioms TiltSeg0429.ready
