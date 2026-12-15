import TiltDB
import TiltImport
import Zone0616
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1232

private noncomputable def pk4928 : Packet EdenMoment.prices 4928 Bundle0616.v0 :=
  witness% EdenMoment.prices 4928 Zone616.valid0 Bundle0616.v0
private theorem check4928 : test 4928 Bundle0616.v0 (EdenMoment.prices 4928) pk4928.result = true := by decide +kernel
theorem ok4928 : Done EdenMoment.prices 4928 := ⟨Bundle0616.v0,pk4928,check4928⟩

private noncomputable def pk4929 : Packet EdenMoment.prices 4929 Bundle0616.v1 :=
  witness% EdenMoment.prices 4929 Zone616.valid1 Bundle0616.v1
private theorem check4929 : test 4929 Bundle0616.v1 (EdenMoment.prices 4929) pk4929.result = true := by decide +kernel
theorem ok4929 : Done EdenMoment.prices 4929 := ⟨Bundle0616.v1,pk4929,check4929⟩

private noncomputable def pk4930 : Packet EdenMoment.prices 4930 Bundle0616.v2 :=
  witness% EdenMoment.prices 4930 Zone616.valid2 Bundle0616.v2
private theorem check4930 : test 4930 Bundle0616.v2 (EdenMoment.prices 4930) pk4930.result = true := by decide +kernel
theorem ok4930 : Done EdenMoment.prices 4930 := ⟨Bundle0616.v2,pk4930,check4930⟩

private noncomputable def pk4931 : Packet EdenMoment.prices 4931 Bundle0616.v3 :=
  witness% EdenMoment.prices 4931 Zone616.valid3 Bundle0616.v3
private theorem check4931 : test 4931 Bundle0616.v3 (EdenMoment.prices 4931) pk4931.result = true := by decide +kernel
theorem ok4931 : Done EdenMoment.prices 4931 := ⟨Bundle0616.v3,pk4931,check4931⟩
theorem ready : Complete prices 4928 4932 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4928) (EdenMoment.single ok4929)) (EdenMoment.merge (EdenMoment.single ok4930) (EdenMoment.single ok4931)))
end TiltSeg1232
#print axioms TiltSeg1232.ready
