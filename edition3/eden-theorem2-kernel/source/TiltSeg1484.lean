import TiltDB
import TiltImport
import Zone0742
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1484

private noncomputable def pk5936 : Packet EdenMoment.prices 5936 Bundle0742.v0 :=
  witness% EdenMoment.prices 5936 Zone742.valid0 Bundle0742.v0
private theorem check5936 : test 5936 Bundle0742.v0 (EdenMoment.prices 5936) pk5936.result = true := by decide +kernel
theorem ok5936 : Done EdenMoment.prices 5936 := ⟨Bundle0742.v0,pk5936,check5936⟩

private noncomputable def pk5937 : Packet EdenMoment.prices 5937 Bundle0742.v1 :=
  witness% EdenMoment.prices 5937 Zone742.valid1 Bundle0742.v1
private theorem check5937 : test 5937 Bundle0742.v1 (EdenMoment.prices 5937) pk5937.result = true := by decide +kernel
theorem ok5937 : Done EdenMoment.prices 5937 := ⟨Bundle0742.v1,pk5937,check5937⟩

private noncomputable def pk5938 : Packet EdenMoment.prices 5938 Bundle0742.v2 :=
  witness% EdenMoment.prices 5938 Zone742.valid2 Bundle0742.v2
private theorem check5938 : test 5938 Bundle0742.v2 (EdenMoment.prices 5938) pk5938.result = true := by decide +kernel
theorem ok5938 : Done EdenMoment.prices 5938 := ⟨Bundle0742.v2,pk5938,check5938⟩

private noncomputable def pk5939 : Packet EdenMoment.prices 5939 Bundle0742.v3 :=
  witness% EdenMoment.prices 5939 Zone742.valid3 Bundle0742.v3
private theorem check5939 : test 5939 Bundle0742.v3 (EdenMoment.prices 5939) pk5939.result = true := by decide +kernel
theorem ok5939 : Done EdenMoment.prices 5939 := ⟨Bundle0742.v3,pk5939,check5939⟩
theorem ready : Complete prices 5936 5940 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5936) (EdenMoment.single ok5937)) (EdenMoment.merge (EdenMoment.single ok5938) (EdenMoment.single ok5939)))
end TiltSeg1484
#print axioms TiltSeg1484.ready
