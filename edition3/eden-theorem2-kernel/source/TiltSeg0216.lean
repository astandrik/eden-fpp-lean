import TiltDB
import TiltImport
import Zone0108
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0216

private noncomputable def pk864 : Packet EdenMoment.prices 864 Bundle0108.v0 :=
  witness% EdenMoment.prices 864 Zone108.valid0 Bundle0108.v0
private theorem check864 : test 864 Bundle0108.v0 (EdenMoment.prices 864) pk864.result = true := by decide +kernel
theorem ok864 : Done EdenMoment.prices 864 := ⟨Bundle0108.v0,pk864,check864⟩

private noncomputable def pk865 : Packet EdenMoment.prices 865 Bundle0108.v1 :=
  witness% EdenMoment.prices 865 Zone108.valid1 Bundle0108.v1
private theorem check865 : test 865 Bundle0108.v1 (EdenMoment.prices 865) pk865.result = true := by decide +kernel
theorem ok865 : Done EdenMoment.prices 865 := ⟨Bundle0108.v1,pk865,check865⟩

private noncomputable def pk866 : Packet EdenMoment.prices 866 Bundle0108.v2 :=
  witness% EdenMoment.prices 866 Zone108.valid2 Bundle0108.v2
private theorem check866 : test 866 Bundle0108.v2 (EdenMoment.prices 866) pk866.result = true := by decide +kernel
theorem ok866 : Done EdenMoment.prices 866 := ⟨Bundle0108.v2,pk866,check866⟩

private noncomputable def pk867 : Packet EdenMoment.prices 867 Bundle0108.v3 :=
  witness% EdenMoment.prices 867 Zone108.valid3 Bundle0108.v3
private theorem check867 : test 867 Bundle0108.v3 (EdenMoment.prices 867) pk867.result = true := by decide +kernel
theorem ok867 : Done EdenMoment.prices 867 := ⟨Bundle0108.v3,pk867,check867⟩
theorem ready : Complete prices 864 868 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok864) (EdenMoment.single ok865)) (EdenMoment.merge (EdenMoment.single ok866) (EdenMoment.single ok867)))
end TiltSeg0216
#print axioms TiltSeg0216.ready
