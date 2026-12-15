import TiltDB
import TiltImport
import Zone0691
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1382

private noncomputable def pk5528 : Packet EdenMoment.prices 5528 Bundle0691.v0 :=
  witness% EdenMoment.prices 5528 Zone691.valid0 Bundle0691.v0
private theorem check5528 : test 5528 Bundle0691.v0 (EdenMoment.prices 5528) pk5528.result = true := by decide +kernel
theorem ok5528 : Done EdenMoment.prices 5528 := ⟨Bundle0691.v0,pk5528,check5528⟩

private noncomputable def pk5529 : Packet EdenMoment.prices 5529 Bundle0691.v1 :=
  witness% EdenMoment.prices 5529 Zone691.valid1 Bundle0691.v1
private theorem check5529 : test 5529 Bundle0691.v1 (EdenMoment.prices 5529) pk5529.result = true := by decide +kernel
theorem ok5529 : Done EdenMoment.prices 5529 := ⟨Bundle0691.v1,pk5529,check5529⟩

private noncomputable def pk5530 : Packet EdenMoment.prices 5530 Bundle0691.v2 :=
  witness% EdenMoment.prices 5530 Zone691.valid2 Bundle0691.v2
private theorem check5530 : test 5530 Bundle0691.v2 (EdenMoment.prices 5530) pk5530.result = true := by decide +kernel
theorem ok5530 : Done EdenMoment.prices 5530 := ⟨Bundle0691.v2,pk5530,check5530⟩

private noncomputable def pk5531 : Packet EdenMoment.prices 5531 Bundle0691.v3 :=
  witness% EdenMoment.prices 5531 Zone691.valid3 Bundle0691.v3
private theorem check5531 : test 5531 Bundle0691.v3 (EdenMoment.prices 5531) pk5531.result = true := by decide +kernel
theorem ok5531 : Done EdenMoment.prices 5531 := ⟨Bundle0691.v3,pk5531,check5531⟩
theorem ready : Complete prices 5528 5532 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5528) (EdenMoment.single ok5529)) (EdenMoment.merge (EdenMoment.single ok5530) (EdenMoment.single ok5531)))
end TiltSeg1382
#print axioms TiltSeg1382.ready
