import TiltDB
import TiltImport
import Zone0116
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0232

private noncomputable def pk928 : Packet EdenMoment.prices 928 Bundle0116.v0 :=
  witness% EdenMoment.prices 928 Zone116.valid0 Bundle0116.v0
private theorem check928 : test 928 Bundle0116.v0 (EdenMoment.prices 928) pk928.result = true := by decide +kernel
theorem ok928 : Done EdenMoment.prices 928 := ⟨Bundle0116.v0,pk928,check928⟩

private noncomputable def pk929 : Packet EdenMoment.prices 929 Bundle0116.v1 :=
  witness% EdenMoment.prices 929 Zone116.valid1 Bundle0116.v1
private theorem check929 : test 929 Bundle0116.v1 (EdenMoment.prices 929) pk929.result = true := by decide +kernel
theorem ok929 : Done EdenMoment.prices 929 := ⟨Bundle0116.v1,pk929,check929⟩

private noncomputable def pk930 : Packet EdenMoment.prices 930 Bundle0116.v2 :=
  witness% EdenMoment.prices 930 Zone116.valid2 Bundle0116.v2
private theorem check930 : test 930 Bundle0116.v2 (EdenMoment.prices 930) pk930.result = true := by decide +kernel
theorem ok930 : Done EdenMoment.prices 930 := ⟨Bundle0116.v2,pk930,check930⟩

private noncomputable def pk931 : Packet EdenMoment.prices 931 Bundle0116.v3 :=
  witness% EdenMoment.prices 931 Zone116.valid3 Bundle0116.v3
private theorem check931 : test 931 Bundle0116.v3 (EdenMoment.prices 931) pk931.result = true := by decide +kernel
theorem ok931 : Done EdenMoment.prices 931 := ⟨Bundle0116.v3,pk931,check931⟩
theorem ready : Complete prices 928 932 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok928) (EdenMoment.single ok929)) (EdenMoment.merge (EdenMoment.single ok930) (EdenMoment.single ok931)))
end TiltSeg0232
#print axioms TiltSeg0232.ready
