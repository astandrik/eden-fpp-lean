import TiltDB
import TiltImport
import Zone0207
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0414

private noncomputable def pk1656 : Packet EdenMoment.prices 1656 Bundle0207.v0 :=
  witness% EdenMoment.prices 1656 Zone207.valid0 Bundle0207.v0
private theorem check1656 : test 1656 Bundle0207.v0 (EdenMoment.prices 1656) pk1656.result = true := by decide +kernel
theorem ok1656 : Done EdenMoment.prices 1656 := ⟨Bundle0207.v0,pk1656,check1656⟩

private noncomputable def pk1657 : Packet EdenMoment.prices 1657 Bundle0207.v1 :=
  witness% EdenMoment.prices 1657 Zone207.valid1 Bundle0207.v1
private theorem check1657 : test 1657 Bundle0207.v1 (EdenMoment.prices 1657) pk1657.result = true := by decide +kernel
theorem ok1657 : Done EdenMoment.prices 1657 := ⟨Bundle0207.v1,pk1657,check1657⟩

private noncomputable def pk1658 : Packet EdenMoment.prices 1658 Bundle0207.v2 :=
  witness% EdenMoment.prices 1658 Zone207.valid2 Bundle0207.v2
private theorem check1658 : test 1658 Bundle0207.v2 (EdenMoment.prices 1658) pk1658.result = true := by decide +kernel
theorem ok1658 : Done EdenMoment.prices 1658 := ⟨Bundle0207.v2,pk1658,check1658⟩

private noncomputable def pk1659 : Packet EdenMoment.prices 1659 Bundle0207.v3 :=
  witness% EdenMoment.prices 1659 Zone207.valid3 Bundle0207.v3
private theorem check1659 : test 1659 Bundle0207.v3 (EdenMoment.prices 1659) pk1659.result = true := by decide +kernel
theorem ok1659 : Done EdenMoment.prices 1659 := ⟨Bundle0207.v3,pk1659,check1659⟩
theorem ready : Complete prices 1656 1660 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1656) (EdenMoment.single ok1657)) (EdenMoment.merge (EdenMoment.single ok1658) (EdenMoment.single ok1659)))
end TiltSeg0414
#print axioms TiltSeg0414.ready
