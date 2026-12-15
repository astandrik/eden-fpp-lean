import TiltDB
import TiltImport
import Zone0196
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0392

private noncomputable def pk1568 : Packet EdenMoment.prices 1568 Bundle0196.v0 :=
  witness% EdenMoment.prices 1568 Zone196.valid0 Bundle0196.v0
private theorem check1568 : test 1568 Bundle0196.v0 (EdenMoment.prices 1568) pk1568.result = true := by decide +kernel
theorem ok1568 : Done EdenMoment.prices 1568 := ⟨Bundle0196.v0,pk1568,check1568⟩

private noncomputable def pk1569 : Packet EdenMoment.prices 1569 Bundle0196.v1 :=
  witness% EdenMoment.prices 1569 Zone196.valid1 Bundle0196.v1
private theorem check1569 : test 1569 Bundle0196.v1 (EdenMoment.prices 1569) pk1569.result = true := by decide +kernel
theorem ok1569 : Done EdenMoment.prices 1569 := ⟨Bundle0196.v1,pk1569,check1569⟩

private noncomputable def pk1570 : Packet EdenMoment.prices 1570 Bundle0196.v2 :=
  witness% EdenMoment.prices 1570 Zone196.valid2 Bundle0196.v2
private theorem check1570 : test 1570 Bundle0196.v2 (EdenMoment.prices 1570) pk1570.result = true := by decide +kernel
theorem ok1570 : Done EdenMoment.prices 1570 := ⟨Bundle0196.v2,pk1570,check1570⟩

private noncomputable def pk1571 : Packet EdenMoment.prices 1571 Bundle0196.v3 :=
  witness% EdenMoment.prices 1571 Zone196.valid3 Bundle0196.v3
private theorem check1571 : test 1571 Bundle0196.v3 (EdenMoment.prices 1571) pk1571.result = true := by decide +kernel
theorem ok1571 : Done EdenMoment.prices 1571 := ⟨Bundle0196.v3,pk1571,check1571⟩
theorem ready : Complete prices 1568 1572 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1568) (EdenMoment.single ok1569)) (EdenMoment.merge (EdenMoment.single ok1570) (EdenMoment.single ok1571)))
end TiltSeg0392
#print axioms TiltSeg0392.ready
