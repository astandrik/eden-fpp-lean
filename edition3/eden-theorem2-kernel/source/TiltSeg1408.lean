import TiltDB
import TiltImport
import Zone0704
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1408

private noncomputable def pk5632 : Packet EdenMoment.prices 5632 Bundle0704.v0 :=
  witness% EdenMoment.prices 5632 Zone704.valid0 Bundle0704.v0
private theorem check5632 : test 5632 Bundle0704.v0 (EdenMoment.prices 5632) pk5632.result = true := by decide +kernel
theorem ok5632 : Done EdenMoment.prices 5632 := ⟨Bundle0704.v0,pk5632,check5632⟩

private noncomputable def pk5633 : Packet EdenMoment.prices 5633 Bundle0704.v1 :=
  witness% EdenMoment.prices 5633 Zone704.valid1 Bundle0704.v1
private theorem check5633 : test 5633 Bundle0704.v1 (EdenMoment.prices 5633) pk5633.result = true := by decide +kernel
theorem ok5633 : Done EdenMoment.prices 5633 := ⟨Bundle0704.v1,pk5633,check5633⟩

private noncomputable def pk5634 : Packet EdenMoment.prices 5634 Bundle0704.v2 :=
  witness% EdenMoment.prices 5634 Zone704.valid2 Bundle0704.v2
private theorem check5634 : test 5634 Bundle0704.v2 (EdenMoment.prices 5634) pk5634.result = true := by decide +kernel
theorem ok5634 : Done EdenMoment.prices 5634 := ⟨Bundle0704.v2,pk5634,check5634⟩

private noncomputable def pk5635 : Packet EdenMoment.prices 5635 Bundle0704.v3 :=
  witness% EdenMoment.prices 5635 Zone704.valid3 Bundle0704.v3
private theorem check5635 : test 5635 Bundle0704.v3 (EdenMoment.prices 5635) pk5635.result = true := by decide +kernel
theorem ok5635 : Done EdenMoment.prices 5635 := ⟨Bundle0704.v3,pk5635,check5635⟩
theorem ready : Complete prices 5632 5636 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5632) (EdenMoment.single ok5633)) (EdenMoment.merge (EdenMoment.single ok5634) (EdenMoment.single ok5635)))
end TiltSeg1408
#print axioms TiltSeg1408.ready
