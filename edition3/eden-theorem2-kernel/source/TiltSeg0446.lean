import TiltDB
import TiltImport
import Zone0223
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0446

private noncomputable def pk1784 : Packet EdenMoment.prices 1784 Bundle0223.v0 :=
  witness% EdenMoment.prices 1784 Zone223.valid0 Bundle0223.v0
private theorem check1784 : test 1784 Bundle0223.v0 (EdenMoment.prices 1784) pk1784.result = true := by decide +kernel
theorem ok1784 : Done EdenMoment.prices 1784 := ⟨Bundle0223.v0,pk1784,check1784⟩

private noncomputable def pk1785 : Packet EdenMoment.prices 1785 Bundle0223.v1 :=
  witness% EdenMoment.prices 1785 Zone223.valid1 Bundle0223.v1
private theorem check1785 : test 1785 Bundle0223.v1 (EdenMoment.prices 1785) pk1785.result = true := by decide +kernel
theorem ok1785 : Done EdenMoment.prices 1785 := ⟨Bundle0223.v1,pk1785,check1785⟩

private noncomputable def pk1786 : Packet EdenMoment.prices 1786 Bundle0223.v2 :=
  witness% EdenMoment.prices 1786 Zone223.valid2 Bundle0223.v2
private theorem check1786 : test 1786 Bundle0223.v2 (EdenMoment.prices 1786) pk1786.result = true := by decide +kernel
theorem ok1786 : Done EdenMoment.prices 1786 := ⟨Bundle0223.v2,pk1786,check1786⟩

private noncomputable def pk1787 : Packet EdenMoment.prices 1787 Bundle0223.v3 :=
  witness% EdenMoment.prices 1787 Zone223.valid3 Bundle0223.v3
private theorem check1787 : test 1787 Bundle0223.v3 (EdenMoment.prices 1787) pk1787.result = true := by decide +kernel
theorem ok1787 : Done EdenMoment.prices 1787 := ⟨Bundle0223.v3,pk1787,check1787⟩
theorem ready : Complete prices 1784 1788 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1784) (EdenMoment.single ok1785)) (EdenMoment.merge (EdenMoment.single ok1786) (EdenMoment.single ok1787)))
end TiltSeg0446
#print axioms TiltSeg0446.ready
