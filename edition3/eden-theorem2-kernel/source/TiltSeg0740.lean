import TiltDB
import TiltImport
import Zone0370
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0740

private noncomputable def pk2960 : Packet EdenMoment.prices 2960 Bundle0370.v0 :=
  witness% EdenMoment.prices 2960 Zone370.valid0 Bundle0370.v0
private theorem check2960 : test 2960 Bundle0370.v0 (EdenMoment.prices 2960) pk2960.result = true := by decide +kernel
theorem ok2960 : Done EdenMoment.prices 2960 := ⟨Bundle0370.v0,pk2960,check2960⟩

private noncomputable def pk2961 : Packet EdenMoment.prices 2961 Bundle0370.v1 :=
  witness% EdenMoment.prices 2961 Zone370.valid1 Bundle0370.v1
private theorem check2961 : test 2961 Bundle0370.v1 (EdenMoment.prices 2961) pk2961.result = true := by decide +kernel
theorem ok2961 : Done EdenMoment.prices 2961 := ⟨Bundle0370.v1,pk2961,check2961⟩

private noncomputable def pk2962 : Packet EdenMoment.prices 2962 Bundle0370.v2 :=
  witness% EdenMoment.prices 2962 Zone370.valid2 Bundle0370.v2
private theorem check2962 : test 2962 Bundle0370.v2 (EdenMoment.prices 2962) pk2962.result = true := by decide +kernel
theorem ok2962 : Done EdenMoment.prices 2962 := ⟨Bundle0370.v2,pk2962,check2962⟩

private noncomputable def pk2963 : Packet EdenMoment.prices 2963 Bundle0370.v3 :=
  witness% EdenMoment.prices 2963 Zone370.valid3 Bundle0370.v3
private theorem check2963 : test 2963 Bundle0370.v3 (EdenMoment.prices 2963) pk2963.result = true := by decide +kernel
theorem ok2963 : Done EdenMoment.prices 2963 := ⟨Bundle0370.v3,pk2963,check2963⟩
theorem ready : Complete prices 2960 2964 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2960) (EdenMoment.single ok2961)) (EdenMoment.merge (EdenMoment.single ok2962) (EdenMoment.single ok2963)))
end TiltSeg0740
#print axioms TiltSeg0740.ready
