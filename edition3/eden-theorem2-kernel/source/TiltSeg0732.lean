import TiltDB
import TiltImport
import Zone0366
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0732

private noncomputable def pk2928 : Packet EdenMoment.prices 2928 Bundle0366.v0 :=
  witness% EdenMoment.prices 2928 Zone366.valid0 Bundle0366.v0
private theorem check2928 : test 2928 Bundle0366.v0 (EdenMoment.prices 2928) pk2928.result = true := by decide +kernel
theorem ok2928 : Done EdenMoment.prices 2928 := ⟨Bundle0366.v0,pk2928,check2928⟩

private noncomputable def pk2929 : Packet EdenMoment.prices 2929 Bundle0366.v1 :=
  witness% EdenMoment.prices 2929 Zone366.valid1 Bundle0366.v1
private theorem check2929 : test 2929 Bundle0366.v1 (EdenMoment.prices 2929) pk2929.result = true := by decide +kernel
theorem ok2929 : Done EdenMoment.prices 2929 := ⟨Bundle0366.v1,pk2929,check2929⟩

private noncomputable def pk2930 : Packet EdenMoment.prices 2930 Bundle0366.v2 :=
  witness% EdenMoment.prices 2930 Zone366.valid2 Bundle0366.v2
private theorem check2930 : test 2930 Bundle0366.v2 (EdenMoment.prices 2930) pk2930.result = true := by decide +kernel
theorem ok2930 : Done EdenMoment.prices 2930 := ⟨Bundle0366.v2,pk2930,check2930⟩

private noncomputable def pk2931 : Packet EdenMoment.prices 2931 Bundle0366.v3 :=
  witness% EdenMoment.prices 2931 Zone366.valid3 Bundle0366.v3
private theorem check2931 : test 2931 Bundle0366.v3 (EdenMoment.prices 2931) pk2931.result = true := by decide +kernel
theorem ok2931 : Done EdenMoment.prices 2931 := ⟨Bundle0366.v3,pk2931,check2931⟩
theorem ready : Complete prices 2928 2932 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2928) (EdenMoment.single ok2929)) (EdenMoment.merge (EdenMoment.single ok2930) (EdenMoment.single ok2931)))
end TiltSeg0732
#print axioms TiltSeg0732.ready
