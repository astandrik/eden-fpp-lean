import TiltDB
import TiltImport
import Zone0217
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0434

private noncomputable def pk1736 : Packet EdenMoment.prices 1736 Bundle0217.v0 :=
  witness% EdenMoment.prices 1736 Zone217.valid0 Bundle0217.v0
private theorem check1736 : test 1736 Bundle0217.v0 (EdenMoment.prices 1736) pk1736.result = true := by decide +kernel
theorem ok1736 : Done EdenMoment.prices 1736 := ⟨Bundle0217.v0,pk1736,check1736⟩

private noncomputable def pk1737 : Packet EdenMoment.prices 1737 Bundle0217.v1 :=
  witness% EdenMoment.prices 1737 Zone217.valid1 Bundle0217.v1
private theorem check1737 : test 1737 Bundle0217.v1 (EdenMoment.prices 1737) pk1737.result = true := by decide +kernel
theorem ok1737 : Done EdenMoment.prices 1737 := ⟨Bundle0217.v1,pk1737,check1737⟩

private noncomputable def pk1738 : Packet EdenMoment.prices 1738 Bundle0217.v2 :=
  witness% EdenMoment.prices 1738 Zone217.valid2 Bundle0217.v2
private theorem check1738 : test 1738 Bundle0217.v2 (EdenMoment.prices 1738) pk1738.result = true := by decide +kernel
theorem ok1738 : Done EdenMoment.prices 1738 := ⟨Bundle0217.v2,pk1738,check1738⟩

private noncomputable def pk1739 : Packet EdenMoment.prices 1739 Bundle0217.v3 :=
  witness% EdenMoment.prices 1739 Zone217.valid3 Bundle0217.v3
private theorem check1739 : test 1739 Bundle0217.v3 (EdenMoment.prices 1739) pk1739.result = true := by decide +kernel
theorem ok1739 : Done EdenMoment.prices 1739 := ⟨Bundle0217.v3,pk1739,check1739⟩
theorem ready : Complete prices 1736 1740 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1736) (EdenMoment.single ok1737)) (EdenMoment.merge (EdenMoment.single ok1738) (EdenMoment.single ok1739)))
end TiltSeg0434
#print axioms TiltSeg0434.ready
