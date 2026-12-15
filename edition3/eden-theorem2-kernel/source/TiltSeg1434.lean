import TiltDB
import TiltImport
import Zone0717
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1434

private noncomputable def pk5736 : Packet EdenMoment.prices 5736 Bundle0717.v0 :=
  witness% EdenMoment.prices 5736 Zone717.valid0 Bundle0717.v0
private theorem check5736 : test 5736 Bundle0717.v0 (EdenMoment.prices 5736) pk5736.result = true := by decide +kernel
theorem ok5736 : Done EdenMoment.prices 5736 := ⟨Bundle0717.v0,pk5736,check5736⟩

private noncomputable def pk5737 : Packet EdenMoment.prices 5737 Bundle0717.v1 :=
  witness% EdenMoment.prices 5737 Zone717.valid1 Bundle0717.v1
private theorem check5737 : test 5737 Bundle0717.v1 (EdenMoment.prices 5737) pk5737.result = true := by decide +kernel
theorem ok5737 : Done EdenMoment.prices 5737 := ⟨Bundle0717.v1,pk5737,check5737⟩

private noncomputable def pk5738 : Packet EdenMoment.prices 5738 Bundle0717.v2 :=
  witness% EdenMoment.prices 5738 Zone717.valid2 Bundle0717.v2
private theorem check5738 : test 5738 Bundle0717.v2 (EdenMoment.prices 5738) pk5738.result = true := by decide +kernel
theorem ok5738 : Done EdenMoment.prices 5738 := ⟨Bundle0717.v2,pk5738,check5738⟩

private noncomputable def pk5739 : Packet EdenMoment.prices 5739 Bundle0717.v3 :=
  witness% EdenMoment.prices 5739 Zone717.valid3 Bundle0717.v3
private theorem check5739 : test 5739 Bundle0717.v3 (EdenMoment.prices 5739) pk5739.result = true := by decide +kernel
theorem ok5739 : Done EdenMoment.prices 5739 := ⟨Bundle0717.v3,pk5739,check5739⟩
theorem ready : Complete prices 5736 5740 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5736) (EdenMoment.single ok5737)) (EdenMoment.merge (EdenMoment.single ok5738) (EdenMoment.single ok5739)))
end TiltSeg1434
#print axioms TiltSeg1434.ready
