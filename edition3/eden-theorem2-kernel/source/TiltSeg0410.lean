import TiltDB
import TiltImport
import Zone0205
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0410

private noncomputable def pk1640 : Packet EdenMoment.prices 1640 Bundle0205.v0 :=
  witness% EdenMoment.prices 1640 Zone205.valid0 Bundle0205.v0
private theorem check1640 : test 1640 Bundle0205.v0 (EdenMoment.prices 1640) pk1640.result = true := by decide +kernel
theorem ok1640 : Done EdenMoment.prices 1640 := ⟨Bundle0205.v0,pk1640,check1640⟩

private noncomputable def pk1641 : Packet EdenMoment.prices 1641 Bundle0205.v1 :=
  witness% EdenMoment.prices 1641 Zone205.valid1 Bundle0205.v1
private theorem check1641 : test 1641 Bundle0205.v1 (EdenMoment.prices 1641) pk1641.result = true := by decide +kernel
theorem ok1641 : Done EdenMoment.prices 1641 := ⟨Bundle0205.v1,pk1641,check1641⟩

private noncomputable def pk1642 : Packet EdenMoment.prices 1642 Bundle0205.v2 :=
  witness% EdenMoment.prices 1642 Zone205.valid2 Bundle0205.v2
private theorem check1642 : test 1642 Bundle0205.v2 (EdenMoment.prices 1642) pk1642.result = true := by decide +kernel
theorem ok1642 : Done EdenMoment.prices 1642 := ⟨Bundle0205.v2,pk1642,check1642⟩

private noncomputable def pk1643 : Packet EdenMoment.prices 1643 Bundle0205.v3 :=
  witness% EdenMoment.prices 1643 Zone205.valid3 Bundle0205.v3
private theorem check1643 : test 1643 Bundle0205.v3 (EdenMoment.prices 1643) pk1643.result = true := by decide +kernel
theorem ok1643 : Done EdenMoment.prices 1643 := ⟨Bundle0205.v3,pk1643,check1643⟩
theorem ready : Complete prices 1640 1644 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1640) (EdenMoment.single ok1641)) (EdenMoment.merge (EdenMoment.single ok1642) (EdenMoment.single ok1643)))
end TiltSeg0410
#print axioms TiltSeg0410.ready
