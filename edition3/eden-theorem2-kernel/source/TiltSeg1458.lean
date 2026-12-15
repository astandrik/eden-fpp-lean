import TiltDB
import TiltImport
import Zone0729
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1458

private noncomputable def pk5832 : Packet EdenMoment.prices 5832 Bundle0729.v0 :=
  witness% EdenMoment.prices 5832 Zone729.valid0 Bundle0729.v0
private theorem check5832 : test 5832 Bundle0729.v0 (EdenMoment.prices 5832) pk5832.result = true := by decide +kernel
theorem ok5832 : Done EdenMoment.prices 5832 := ⟨Bundle0729.v0,pk5832,check5832⟩

private noncomputable def pk5833 : Packet EdenMoment.prices 5833 Bundle0729.v1 :=
  witness% EdenMoment.prices 5833 Zone729.valid1 Bundle0729.v1
private theorem check5833 : test 5833 Bundle0729.v1 (EdenMoment.prices 5833) pk5833.result = true := by decide +kernel
theorem ok5833 : Done EdenMoment.prices 5833 := ⟨Bundle0729.v1,pk5833,check5833⟩

private noncomputable def pk5834 : Packet EdenMoment.prices 5834 Bundle0729.v2 :=
  witness% EdenMoment.prices 5834 Zone729.valid2 Bundle0729.v2
private theorem check5834 : test 5834 Bundle0729.v2 (EdenMoment.prices 5834) pk5834.result = true := by decide +kernel
theorem ok5834 : Done EdenMoment.prices 5834 := ⟨Bundle0729.v2,pk5834,check5834⟩

private noncomputable def pk5835 : Packet EdenMoment.prices 5835 Bundle0729.v3 :=
  witness% EdenMoment.prices 5835 Zone729.valid3 Bundle0729.v3
private theorem check5835 : test 5835 Bundle0729.v3 (EdenMoment.prices 5835) pk5835.result = true := by decide +kernel
theorem ok5835 : Done EdenMoment.prices 5835 := ⟨Bundle0729.v3,pk5835,check5835⟩
theorem ready : Complete prices 5832 5836 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5832) (EdenMoment.single ok5833)) (EdenMoment.merge (EdenMoment.single ok5834) (EdenMoment.single ok5835)))
end TiltSeg1458
#print axioms TiltSeg1458.ready
