import TiltDB
import TiltImport
import Zone0355
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0710

private noncomputable def pk2840 : Packet EdenMoment.prices 2840 Bundle0355.v0 :=
  witness% EdenMoment.prices 2840 Zone355.valid0 Bundle0355.v0
private theorem check2840 : test 2840 Bundle0355.v0 (EdenMoment.prices 2840) pk2840.result = true := by decide +kernel
theorem ok2840 : Done EdenMoment.prices 2840 := ⟨Bundle0355.v0,pk2840,check2840⟩

private noncomputable def pk2841 : Packet EdenMoment.prices 2841 Bundle0355.v1 :=
  witness% EdenMoment.prices 2841 Zone355.valid1 Bundle0355.v1
private theorem check2841 : test 2841 Bundle0355.v1 (EdenMoment.prices 2841) pk2841.result = true := by decide +kernel
theorem ok2841 : Done EdenMoment.prices 2841 := ⟨Bundle0355.v1,pk2841,check2841⟩

private noncomputable def pk2842 : Packet EdenMoment.prices 2842 Bundle0355.v2 :=
  witness% EdenMoment.prices 2842 Zone355.valid2 Bundle0355.v2
private theorem check2842 : test 2842 Bundle0355.v2 (EdenMoment.prices 2842) pk2842.result = true := by decide +kernel
theorem ok2842 : Done EdenMoment.prices 2842 := ⟨Bundle0355.v2,pk2842,check2842⟩

private noncomputable def pk2843 : Packet EdenMoment.prices 2843 Bundle0355.v3 :=
  witness% EdenMoment.prices 2843 Zone355.valid3 Bundle0355.v3
private theorem check2843 : test 2843 Bundle0355.v3 (EdenMoment.prices 2843) pk2843.result = true := by decide +kernel
theorem ok2843 : Done EdenMoment.prices 2843 := ⟨Bundle0355.v3,pk2843,check2843⟩
theorem ready : Complete prices 2840 2844 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2840) (EdenMoment.single ok2841)) (EdenMoment.merge (EdenMoment.single ok2842) (EdenMoment.single ok2843)))
end TiltSeg0710
#print axioms TiltSeg0710.ready
