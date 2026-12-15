import TiltDB
import TiltImport
import Zone0608
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1216

private noncomputable def pk4864 : Packet EdenMoment.prices 4864 Bundle0608.v0 :=
  witness% EdenMoment.prices 4864 Zone608.valid0 Bundle0608.v0
private theorem check4864 : test 4864 Bundle0608.v0 (EdenMoment.prices 4864) pk4864.result = true := by decide +kernel
theorem ok4864 : Done EdenMoment.prices 4864 := ⟨Bundle0608.v0,pk4864,check4864⟩

private noncomputable def pk4865 : Packet EdenMoment.prices 4865 Bundle0608.v1 :=
  witness% EdenMoment.prices 4865 Zone608.valid1 Bundle0608.v1
private theorem check4865 : test 4865 Bundle0608.v1 (EdenMoment.prices 4865) pk4865.result = true := by decide +kernel
theorem ok4865 : Done EdenMoment.prices 4865 := ⟨Bundle0608.v1,pk4865,check4865⟩

private noncomputable def pk4866 : Packet EdenMoment.prices 4866 Bundle0608.v2 :=
  witness% EdenMoment.prices 4866 Zone608.valid2 Bundle0608.v2
private theorem check4866 : test 4866 Bundle0608.v2 (EdenMoment.prices 4866) pk4866.result = true := by decide +kernel
theorem ok4866 : Done EdenMoment.prices 4866 := ⟨Bundle0608.v2,pk4866,check4866⟩

private noncomputable def pk4867 : Packet EdenMoment.prices 4867 Bundle0608.v3 :=
  witness% EdenMoment.prices 4867 Zone608.valid3 Bundle0608.v3
private theorem check4867 : test 4867 Bundle0608.v3 (EdenMoment.prices 4867) pk4867.result = true := by decide +kernel
theorem ok4867 : Done EdenMoment.prices 4867 := ⟨Bundle0608.v3,pk4867,check4867⟩
theorem ready : Complete prices 4864 4868 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4864) (EdenMoment.single ok4865)) (EdenMoment.merge (EdenMoment.single ok4866) (EdenMoment.single ok4867)))
end TiltSeg1216
#print axioms TiltSeg1216.ready
