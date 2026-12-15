import TiltDB
import TiltImport
import Zone0698
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1396

private noncomputable def pk5584 : Packet EdenMoment.prices 5584 Bundle0698.v0 :=
  witness% EdenMoment.prices 5584 Zone698.valid0 Bundle0698.v0
private theorem check5584 : test 5584 Bundle0698.v0 (EdenMoment.prices 5584) pk5584.result = true := by decide +kernel
theorem ok5584 : Done EdenMoment.prices 5584 := ⟨Bundle0698.v0,pk5584,check5584⟩

private noncomputable def pk5585 : Packet EdenMoment.prices 5585 Bundle0698.v1 :=
  witness% EdenMoment.prices 5585 Zone698.valid1 Bundle0698.v1
private theorem check5585 : test 5585 Bundle0698.v1 (EdenMoment.prices 5585) pk5585.result = true := by decide +kernel
theorem ok5585 : Done EdenMoment.prices 5585 := ⟨Bundle0698.v1,pk5585,check5585⟩

private noncomputable def pk5586 : Packet EdenMoment.prices 5586 Bundle0698.v2 :=
  witness% EdenMoment.prices 5586 Zone698.valid2 Bundle0698.v2
private theorem check5586 : test 5586 Bundle0698.v2 (EdenMoment.prices 5586) pk5586.result = true := by decide +kernel
theorem ok5586 : Done EdenMoment.prices 5586 := ⟨Bundle0698.v2,pk5586,check5586⟩

private noncomputable def pk5587 : Packet EdenMoment.prices 5587 Bundle0698.v3 :=
  witness% EdenMoment.prices 5587 Zone698.valid3 Bundle0698.v3
private theorem check5587 : test 5587 Bundle0698.v3 (EdenMoment.prices 5587) pk5587.result = true := by decide +kernel
theorem ok5587 : Done EdenMoment.prices 5587 := ⟨Bundle0698.v3,pk5587,check5587⟩
theorem ready : Complete prices 5584 5588 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5584) (EdenMoment.single ok5585)) (EdenMoment.merge (EdenMoment.single ok5586) (EdenMoment.single ok5587)))
end TiltSeg1396
#print axioms TiltSeg1396.ready
