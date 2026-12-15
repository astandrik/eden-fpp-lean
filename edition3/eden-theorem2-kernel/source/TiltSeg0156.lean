import TiltDB
import TiltImport
import Zone0078
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0156

private noncomputable def pk624 : Packet EdenMoment.prices 624 Bundle0078.v0 :=
  witness% EdenMoment.prices 624 Zone78.valid0 Bundle0078.v0
private theorem check624 : test 624 Bundle0078.v0 (EdenMoment.prices 624) pk624.result = true := by decide +kernel
theorem ok624 : Done EdenMoment.prices 624 := ⟨Bundle0078.v0,pk624,check624⟩

private noncomputable def pk625 : Packet EdenMoment.prices 625 Bundle0078.v1 :=
  witness% EdenMoment.prices 625 Zone78.valid1 Bundle0078.v1
private theorem check625 : test 625 Bundle0078.v1 (EdenMoment.prices 625) pk625.result = true := by decide +kernel
theorem ok625 : Done EdenMoment.prices 625 := ⟨Bundle0078.v1,pk625,check625⟩

private noncomputable def pk626 : Packet EdenMoment.prices 626 Bundle0078.v2 :=
  witness% EdenMoment.prices 626 Zone78.valid2 Bundle0078.v2
private theorem check626 : test 626 Bundle0078.v2 (EdenMoment.prices 626) pk626.result = true := by decide +kernel
theorem ok626 : Done EdenMoment.prices 626 := ⟨Bundle0078.v2,pk626,check626⟩

private noncomputable def pk627 : Packet EdenMoment.prices 627 Bundle0078.v3 :=
  witness% EdenMoment.prices 627 Zone78.valid3 Bundle0078.v3
private theorem check627 : test 627 Bundle0078.v3 (EdenMoment.prices 627) pk627.result = true := by decide +kernel
theorem ok627 : Done EdenMoment.prices 627 := ⟨Bundle0078.v3,pk627,check627⟩
theorem ready : Complete prices 624 628 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok624) (EdenMoment.single ok625)) (EdenMoment.merge (EdenMoment.single ok626) (EdenMoment.single ok627)))
end TiltSeg0156
#print axioms TiltSeg0156.ready
