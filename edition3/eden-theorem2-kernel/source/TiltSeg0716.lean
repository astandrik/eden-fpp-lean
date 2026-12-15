import TiltDB
import TiltImport
import Zone0358
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0716

private noncomputable def pk2864 : Packet EdenMoment.prices 2864 Bundle0358.v0 :=
  witness% EdenMoment.prices 2864 Zone358.valid0 Bundle0358.v0
private theorem check2864 : test 2864 Bundle0358.v0 (EdenMoment.prices 2864) pk2864.result = true := by decide +kernel
theorem ok2864 : Done EdenMoment.prices 2864 := ⟨Bundle0358.v0,pk2864,check2864⟩

private noncomputable def pk2865 : Packet EdenMoment.prices 2865 Bundle0358.v1 :=
  witness% EdenMoment.prices 2865 Zone358.valid1 Bundle0358.v1
private theorem check2865 : test 2865 Bundle0358.v1 (EdenMoment.prices 2865) pk2865.result = true := by decide +kernel
theorem ok2865 : Done EdenMoment.prices 2865 := ⟨Bundle0358.v1,pk2865,check2865⟩

private noncomputable def pk2866 : Packet EdenMoment.prices 2866 Bundle0358.v2 :=
  witness% EdenMoment.prices 2866 Zone358.valid2 Bundle0358.v2
private theorem check2866 : test 2866 Bundle0358.v2 (EdenMoment.prices 2866) pk2866.result = true := by decide +kernel
theorem ok2866 : Done EdenMoment.prices 2866 := ⟨Bundle0358.v2,pk2866,check2866⟩

private noncomputable def pk2867 : Packet EdenMoment.prices 2867 Bundle0358.v3 :=
  witness% EdenMoment.prices 2867 Zone358.valid3 Bundle0358.v3
private theorem check2867 : test 2867 Bundle0358.v3 (EdenMoment.prices 2867) pk2867.result = true := by decide +kernel
theorem ok2867 : Done EdenMoment.prices 2867 := ⟨Bundle0358.v3,pk2867,check2867⟩
theorem ready : Complete prices 2864 2868 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2864) (EdenMoment.single ok2865)) (EdenMoment.merge (EdenMoment.single ok2866) (EdenMoment.single ok2867)))
end TiltSeg0716
#print axioms TiltSeg0716.ready
