import TiltDB
import TiltImport
import Zone0364
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0728

private noncomputable def pk2912 : Packet EdenMoment.prices 2912 Bundle0364.v0 :=
  witness% EdenMoment.prices 2912 Zone364.valid0 Bundle0364.v0
private theorem check2912 : test 2912 Bundle0364.v0 (EdenMoment.prices 2912) pk2912.result = true := by decide +kernel
theorem ok2912 : Done EdenMoment.prices 2912 := ⟨Bundle0364.v0,pk2912,check2912⟩

private noncomputable def pk2913 : Packet EdenMoment.prices 2913 Bundle0364.v1 :=
  witness% EdenMoment.prices 2913 Zone364.valid1 Bundle0364.v1
private theorem check2913 : test 2913 Bundle0364.v1 (EdenMoment.prices 2913) pk2913.result = true := by decide +kernel
theorem ok2913 : Done EdenMoment.prices 2913 := ⟨Bundle0364.v1,pk2913,check2913⟩

private noncomputable def pk2914 : Packet EdenMoment.prices 2914 Bundle0364.v2 :=
  witness% EdenMoment.prices 2914 Zone364.valid2 Bundle0364.v2
private theorem check2914 : test 2914 Bundle0364.v2 (EdenMoment.prices 2914) pk2914.result = true := by decide +kernel
theorem ok2914 : Done EdenMoment.prices 2914 := ⟨Bundle0364.v2,pk2914,check2914⟩

private noncomputable def pk2915 : Packet EdenMoment.prices 2915 Bundle0364.v3 :=
  witness% EdenMoment.prices 2915 Zone364.valid3 Bundle0364.v3
private theorem check2915 : test 2915 Bundle0364.v3 (EdenMoment.prices 2915) pk2915.result = true := by decide +kernel
theorem ok2915 : Done EdenMoment.prices 2915 := ⟨Bundle0364.v3,pk2915,check2915⟩
theorem ready : Complete prices 2912 2916 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2912) (EdenMoment.single ok2913)) (EdenMoment.merge (EdenMoment.single ok2914) (EdenMoment.single ok2915)))
end TiltSeg0728
#print axioms TiltSeg0728.ready
