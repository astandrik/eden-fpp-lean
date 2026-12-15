import TiltDB
import TiltImport
import Zone0342
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0684

private noncomputable def pk2736 : Packet EdenMoment.prices 2736 Bundle0342.v0 :=
  witness% EdenMoment.prices 2736 Zone342.valid0 Bundle0342.v0
private theorem check2736 : test 2736 Bundle0342.v0 (EdenMoment.prices 2736) pk2736.result = true := by decide +kernel
theorem ok2736 : Done EdenMoment.prices 2736 := ⟨Bundle0342.v0,pk2736,check2736⟩

private noncomputable def pk2737 : Packet EdenMoment.prices 2737 Bundle0342.v1 :=
  witness% EdenMoment.prices 2737 Zone342.valid1 Bundle0342.v1
private theorem check2737 : test 2737 Bundle0342.v1 (EdenMoment.prices 2737) pk2737.result = true := by decide +kernel
theorem ok2737 : Done EdenMoment.prices 2737 := ⟨Bundle0342.v1,pk2737,check2737⟩

private noncomputable def pk2738 : Packet EdenMoment.prices 2738 Bundle0342.v2 :=
  witness% EdenMoment.prices 2738 Zone342.valid2 Bundle0342.v2
private theorem check2738 : test 2738 Bundle0342.v2 (EdenMoment.prices 2738) pk2738.result = true := by decide +kernel
theorem ok2738 : Done EdenMoment.prices 2738 := ⟨Bundle0342.v2,pk2738,check2738⟩

private noncomputable def pk2739 : Packet EdenMoment.prices 2739 Bundle0342.v3 :=
  witness% EdenMoment.prices 2739 Zone342.valid3 Bundle0342.v3
private theorem check2739 : test 2739 Bundle0342.v3 (EdenMoment.prices 2739) pk2739.result = true := by decide +kernel
theorem ok2739 : Done EdenMoment.prices 2739 := ⟨Bundle0342.v3,pk2739,check2739⟩
theorem ready : Complete prices 2736 2740 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2736) (EdenMoment.single ok2737)) (EdenMoment.merge (EdenMoment.single ok2738) (EdenMoment.single ok2739)))
end TiltSeg0684
#print axioms TiltSeg0684.ready
