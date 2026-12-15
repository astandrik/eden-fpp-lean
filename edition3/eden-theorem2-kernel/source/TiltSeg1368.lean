import TiltDB
import TiltImport
import Zone0684
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1368

private noncomputable def pk5472 : Packet EdenMoment.prices 5472 Bundle0684.v0 :=
  witness% EdenMoment.prices 5472 Zone684.valid0 Bundle0684.v0
private theorem check5472 : test 5472 Bundle0684.v0 (EdenMoment.prices 5472) pk5472.result = true := by decide +kernel
theorem ok5472 : Done EdenMoment.prices 5472 := ⟨Bundle0684.v0,pk5472,check5472⟩

private noncomputable def pk5473 : Packet EdenMoment.prices 5473 Bundle0684.v1 :=
  witness% EdenMoment.prices 5473 Zone684.valid1 Bundle0684.v1
private theorem check5473 : test 5473 Bundle0684.v1 (EdenMoment.prices 5473) pk5473.result = true := by decide +kernel
theorem ok5473 : Done EdenMoment.prices 5473 := ⟨Bundle0684.v1,pk5473,check5473⟩

private noncomputable def pk5474 : Packet EdenMoment.prices 5474 Bundle0684.v2 :=
  witness% EdenMoment.prices 5474 Zone684.valid2 Bundle0684.v2
private theorem check5474 : test 5474 Bundle0684.v2 (EdenMoment.prices 5474) pk5474.result = true := by decide +kernel
theorem ok5474 : Done EdenMoment.prices 5474 := ⟨Bundle0684.v2,pk5474,check5474⟩

private noncomputable def pk5475 : Packet EdenMoment.prices 5475 Bundle0684.v3 :=
  witness% EdenMoment.prices 5475 Zone684.valid3 Bundle0684.v3
private theorem check5475 : test 5475 Bundle0684.v3 (EdenMoment.prices 5475) pk5475.result = true := by decide +kernel
theorem ok5475 : Done EdenMoment.prices 5475 := ⟨Bundle0684.v3,pk5475,check5475⟩
theorem ready : Complete prices 5472 5476 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5472) (EdenMoment.single ok5473)) (EdenMoment.merge (EdenMoment.single ok5474) (EdenMoment.single ok5475)))
end TiltSeg1368
#print axioms TiltSeg1368.ready
