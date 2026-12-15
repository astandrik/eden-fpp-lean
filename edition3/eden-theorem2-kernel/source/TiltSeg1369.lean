import TiltDB
import TiltImport
import Zone0684
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1369

private noncomputable def pk5476 : Packet EdenMoment.prices 5476 Bundle0684.v4 :=
  witness% EdenMoment.prices 5476 Zone684.valid4 Bundle0684.v4
private theorem check5476 : test 5476 Bundle0684.v4 (EdenMoment.prices 5476) pk5476.result = true := by decide +kernel
theorem ok5476 : Done EdenMoment.prices 5476 := ⟨Bundle0684.v4,pk5476,check5476⟩

private noncomputable def pk5477 : Packet EdenMoment.prices 5477 Bundle0684.v5 :=
  witness% EdenMoment.prices 5477 Zone684.valid5 Bundle0684.v5
private theorem check5477 : test 5477 Bundle0684.v5 (EdenMoment.prices 5477) pk5477.result = true := by decide +kernel
theorem ok5477 : Done EdenMoment.prices 5477 := ⟨Bundle0684.v5,pk5477,check5477⟩

private noncomputable def pk5478 : Packet EdenMoment.prices 5478 Bundle0684.v6 :=
  witness% EdenMoment.prices 5478 Zone684.valid6 Bundle0684.v6
private theorem check5478 : test 5478 Bundle0684.v6 (EdenMoment.prices 5478) pk5478.result = true := by decide +kernel
theorem ok5478 : Done EdenMoment.prices 5478 := ⟨Bundle0684.v6,pk5478,check5478⟩

private noncomputable def pk5479 : Packet EdenMoment.prices 5479 Bundle0684.v7 :=
  witness% EdenMoment.prices 5479 Zone684.valid7 Bundle0684.v7
private theorem check5479 : test 5479 Bundle0684.v7 (EdenMoment.prices 5479) pk5479.result = true := by decide +kernel
theorem ok5479 : Done EdenMoment.prices 5479 := ⟨Bundle0684.v7,pk5479,check5479⟩
theorem ready : Complete prices 5476 5480 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5476) (EdenMoment.single ok5477)) (EdenMoment.merge (EdenMoment.single ok5478) (EdenMoment.single ok5479)))
end TiltSeg1369
#print axioms TiltSeg1369.ready
