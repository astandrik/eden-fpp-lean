import TiltDB
import TiltImport
import Zone0270
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0540

private noncomputable def pk2160 : Packet EdenMoment.prices 2160 Bundle0270.v0 :=
  witness% EdenMoment.prices 2160 Zone270.valid0 Bundle0270.v0
private theorem check2160 : test 2160 Bundle0270.v0 (EdenMoment.prices 2160) pk2160.result = true := by decide +kernel
theorem ok2160 : Done EdenMoment.prices 2160 := ⟨Bundle0270.v0,pk2160,check2160⟩

private noncomputable def pk2161 : Packet EdenMoment.prices 2161 Bundle0270.v1 :=
  witness% EdenMoment.prices 2161 Zone270.valid1 Bundle0270.v1
private theorem check2161 : test 2161 Bundle0270.v1 (EdenMoment.prices 2161) pk2161.result = true := by decide +kernel
theorem ok2161 : Done EdenMoment.prices 2161 := ⟨Bundle0270.v1,pk2161,check2161⟩

private noncomputable def pk2162 : Packet EdenMoment.prices 2162 Bundle0270.v2 :=
  witness% EdenMoment.prices 2162 Zone270.valid2 Bundle0270.v2
private theorem check2162 : test 2162 Bundle0270.v2 (EdenMoment.prices 2162) pk2162.result = true := by decide +kernel
theorem ok2162 : Done EdenMoment.prices 2162 := ⟨Bundle0270.v2,pk2162,check2162⟩

private noncomputable def pk2163 : Packet EdenMoment.prices 2163 Bundle0270.v3 :=
  witness% EdenMoment.prices 2163 Zone270.valid3 Bundle0270.v3
private theorem check2163 : test 2163 Bundle0270.v3 (EdenMoment.prices 2163) pk2163.result = true := by decide +kernel
theorem ok2163 : Done EdenMoment.prices 2163 := ⟨Bundle0270.v3,pk2163,check2163⟩
theorem ready : Complete prices 2160 2164 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2160) (EdenMoment.single ok2161)) (EdenMoment.merge (EdenMoment.single ok2162) (EdenMoment.single ok2163)))
end TiltSeg0540
#print axioms TiltSeg0540.ready
