import TiltDB
import TiltImport
import Zone0733
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1466

private noncomputable def pk5864 : Packet EdenMoment.prices 5864 Bundle0733.v0 :=
  witness% EdenMoment.prices 5864 Zone733.valid0 Bundle0733.v0
private theorem check5864 : test 5864 Bundle0733.v0 (EdenMoment.prices 5864) pk5864.result = true := by decide +kernel
theorem ok5864 : Done EdenMoment.prices 5864 := ⟨Bundle0733.v0,pk5864,check5864⟩

private noncomputable def pk5865 : Packet EdenMoment.prices 5865 Bundle0733.v1 :=
  witness% EdenMoment.prices 5865 Zone733.valid1 Bundle0733.v1
private theorem check5865 : test 5865 Bundle0733.v1 (EdenMoment.prices 5865) pk5865.result = true := by decide +kernel
theorem ok5865 : Done EdenMoment.prices 5865 := ⟨Bundle0733.v1,pk5865,check5865⟩

private noncomputable def pk5866 : Packet EdenMoment.prices 5866 Bundle0733.v2 :=
  witness% EdenMoment.prices 5866 Zone733.valid2 Bundle0733.v2
private theorem check5866 : test 5866 Bundle0733.v2 (EdenMoment.prices 5866) pk5866.result = true := by decide +kernel
theorem ok5866 : Done EdenMoment.prices 5866 := ⟨Bundle0733.v2,pk5866,check5866⟩

private noncomputable def pk5867 : Packet EdenMoment.prices 5867 Bundle0733.v3 :=
  witness% EdenMoment.prices 5867 Zone733.valid3 Bundle0733.v3
private theorem check5867 : test 5867 Bundle0733.v3 (EdenMoment.prices 5867) pk5867.result = true := by decide +kernel
theorem ok5867 : Done EdenMoment.prices 5867 := ⟨Bundle0733.v3,pk5867,check5867⟩
theorem ready : Complete prices 5864 5868 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5864) (EdenMoment.single ok5865)) (EdenMoment.merge (EdenMoment.single ok5866) (EdenMoment.single ok5867)))
end TiltSeg1466
#print axioms TiltSeg1466.ready
