import TiltDB
import TiltImport
import Zone0722
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1444

private noncomputable def pk5776 : Packet EdenMoment.prices 5776 Bundle0722.v0 :=
  witness% EdenMoment.prices 5776 Zone722.valid0 Bundle0722.v0
private theorem check5776 : test 5776 Bundle0722.v0 (EdenMoment.prices 5776) pk5776.result = true := by decide +kernel
theorem ok5776 : Done EdenMoment.prices 5776 := ⟨Bundle0722.v0,pk5776,check5776⟩

private noncomputable def pk5777 : Packet EdenMoment.prices 5777 Bundle0722.v1 :=
  witness% EdenMoment.prices 5777 Zone722.valid1 Bundle0722.v1
private theorem check5777 : test 5777 Bundle0722.v1 (EdenMoment.prices 5777) pk5777.result = true := by decide +kernel
theorem ok5777 : Done EdenMoment.prices 5777 := ⟨Bundle0722.v1,pk5777,check5777⟩

private noncomputable def pk5778 : Packet EdenMoment.prices 5778 Bundle0722.v2 :=
  witness% EdenMoment.prices 5778 Zone722.valid2 Bundle0722.v2
private theorem check5778 : test 5778 Bundle0722.v2 (EdenMoment.prices 5778) pk5778.result = true := by decide +kernel
theorem ok5778 : Done EdenMoment.prices 5778 := ⟨Bundle0722.v2,pk5778,check5778⟩

private noncomputable def pk5779 : Packet EdenMoment.prices 5779 Bundle0722.v3 :=
  witness% EdenMoment.prices 5779 Zone722.valid3 Bundle0722.v3
private theorem check5779 : test 5779 Bundle0722.v3 (EdenMoment.prices 5779) pk5779.result = true := by decide +kernel
theorem ok5779 : Done EdenMoment.prices 5779 := ⟨Bundle0722.v3,pk5779,check5779⟩
theorem ready : Complete prices 5776 5780 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5776) (EdenMoment.single ok5777)) (EdenMoment.merge (EdenMoment.single ok5778) (EdenMoment.single ok5779)))
end TiltSeg1444
#print axioms TiltSeg1444.ready
