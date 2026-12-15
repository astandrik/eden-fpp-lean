import TiltDB
import TiltImport
import Zone0117
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0234

private noncomputable def pk936 : Packet EdenMoment.prices 936 Bundle0117.v0 :=
  witness% EdenMoment.prices 936 Zone117.valid0 Bundle0117.v0
private theorem check936 : test 936 Bundle0117.v0 (EdenMoment.prices 936) pk936.result = true := by decide +kernel
theorem ok936 : Done EdenMoment.prices 936 := ⟨Bundle0117.v0,pk936,check936⟩

private noncomputable def pk937 : Packet EdenMoment.prices 937 Bundle0117.v1 :=
  witness% EdenMoment.prices 937 Zone117.valid1 Bundle0117.v1
private theorem check937 : test 937 Bundle0117.v1 (EdenMoment.prices 937) pk937.result = true := by decide +kernel
theorem ok937 : Done EdenMoment.prices 937 := ⟨Bundle0117.v1,pk937,check937⟩

private noncomputable def pk938 : Packet EdenMoment.prices 938 Bundle0117.v2 :=
  witness% EdenMoment.prices 938 Zone117.valid2 Bundle0117.v2
private theorem check938 : test 938 Bundle0117.v2 (EdenMoment.prices 938) pk938.result = true := by decide +kernel
theorem ok938 : Done EdenMoment.prices 938 := ⟨Bundle0117.v2,pk938,check938⟩

private noncomputable def pk939 : Packet EdenMoment.prices 939 Bundle0117.v3 :=
  witness% EdenMoment.prices 939 Zone117.valid3 Bundle0117.v3
private theorem check939 : test 939 Bundle0117.v3 (EdenMoment.prices 939) pk939.result = true := by decide +kernel
theorem ok939 : Done EdenMoment.prices 939 := ⟨Bundle0117.v3,pk939,check939⟩
theorem ready : Complete prices 936 940 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok936) (EdenMoment.single ok937)) (EdenMoment.merge (EdenMoment.single ok938) (EdenMoment.single ok939)))
end TiltSeg0234
#print axioms TiltSeg0234.ready
