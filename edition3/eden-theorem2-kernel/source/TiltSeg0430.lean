import TiltDB
import TiltImport
import Zone0215
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0430

private noncomputable def pk1720 : Packet EdenMoment.prices 1720 Bundle0215.v0 :=
  witness% EdenMoment.prices 1720 Zone215.valid0 Bundle0215.v0
private theorem check1720 : test 1720 Bundle0215.v0 (EdenMoment.prices 1720) pk1720.result = true := by decide +kernel
theorem ok1720 : Done EdenMoment.prices 1720 := ⟨Bundle0215.v0,pk1720,check1720⟩

private noncomputable def pk1721 : Packet EdenMoment.prices 1721 Bundle0215.v1 :=
  witness% EdenMoment.prices 1721 Zone215.valid1 Bundle0215.v1
private theorem check1721 : test 1721 Bundle0215.v1 (EdenMoment.prices 1721) pk1721.result = true := by decide +kernel
theorem ok1721 : Done EdenMoment.prices 1721 := ⟨Bundle0215.v1,pk1721,check1721⟩

private noncomputable def pk1722 : Packet EdenMoment.prices 1722 Bundle0215.v2 :=
  witness% EdenMoment.prices 1722 Zone215.valid2 Bundle0215.v2
private theorem check1722 : test 1722 Bundle0215.v2 (EdenMoment.prices 1722) pk1722.result = true := by decide +kernel
theorem ok1722 : Done EdenMoment.prices 1722 := ⟨Bundle0215.v2,pk1722,check1722⟩

private noncomputable def pk1723 : Packet EdenMoment.prices 1723 Bundle0215.v3 :=
  witness% EdenMoment.prices 1723 Zone215.valid3 Bundle0215.v3
private theorem check1723 : test 1723 Bundle0215.v3 (EdenMoment.prices 1723) pk1723.result = true := by decide +kernel
theorem ok1723 : Done EdenMoment.prices 1723 := ⟨Bundle0215.v3,pk1723,check1723⟩
theorem ready : Complete prices 1720 1724 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1720) (EdenMoment.single ok1721)) (EdenMoment.merge (EdenMoment.single ok1722) (EdenMoment.single ok1723)))
end TiltSeg0430
#print axioms TiltSeg0430.ready
