import TiltDB
import TiltImport
import Zone0367
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0734

private noncomputable def pk2936 : Packet EdenMoment.prices 2936 Bundle0367.v0 :=
  witness% EdenMoment.prices 2936 Zone367.valid0 Bundle0367.v0
private theorem check2936 : test 2936 Bundle0367.v0 (EdenMoment.prices 2936) pk2936.result = true := by decide +kernel
theorem ok2936 : Done EdenMoment.prices 2936 := ⟨Bundle0367.v0,pk2936,check2936⟩

private noncomputable def pk2937 : Packet EdenMoment.prices 2937 Bundle0367.v1 :=
  witness% EdenMoment.prices 2937 Zone367.valid1 Bundle0367.v1
private theorem check2937 : test 2937 Bundle0367.v1 (EdenMoment.prices 2937) pk2937.result = true := by decide +kernel
theorem ok2937 : Done EdenMoment.prices 2937 := ⟨Bundle0367.v1,pk2937,check2937⟩

private noncomputable def pk2938 : Packet EdenMoment.prices 2938 Bundle0367.v2 :=
  witness% EdenMoment.prices 2938 Zone367.valid2 Bundle0367.v2
private theorem check2938 : test 2938 Bundle0367.v2 (EdenMoment.prices 2938) pk2938.result = true := by decide +kernel
theorem ok2938 : Done EdenMoment.prices 2938 := ⟨Bundle0367.v2,pk2938,check2938⟩

private noncomputable def pk2939 : Packet EdenMoment.prices 2939 Bundle0367.v3 :=
  witness% EdenMoment.prices 2939 Zone367.valid3 Bundle0367.v3
private theorem check2939 : test 2939 Bundle0367.v3 (EdenMoment.prices 2939) pk2939.result = true := by decide +kernel
theorem ok2939 : Done EdenMoment.prices 2939 := ⟨Bundle0367.v3,pk2939,check2939⟩
theorem ready : Complete prices 2936 2940 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2936) (EdenMoment.single ok2937)) (EdenMoment.merge (EdenMoment.single ok2938) (EdenMoment.single ok2939)))
end TiltSeg0734
#print axioms TiltSeg0734.ready
