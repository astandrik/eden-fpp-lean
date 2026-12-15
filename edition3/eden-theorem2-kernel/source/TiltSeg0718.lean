import TiltDB
import TiltImport
import Zone0359
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0718

private noncomputable def pk2872 : Packet EdenMoment.prices 2872 Bundle0359.v0 :=
  witness% EdenMoment.prices 2872 Zone359.valid0 Bundle0359.v0
private theorem check2872 : test 2872 Bundle0359.v0 (EdenMoment.prices 2872) pk2872.result = true := by decide +kernel
theorem ok2872 : Done EdenMoment.prices 2872 := ⟨Bundle0359.v0,pk2872,check2872⟩

private noncomputable def pk2873 : Packet EdenMoment.prices 2873 Bundle0359.v1 :=
  witness% EdenMoment.prices 2873 Zone359.valid1 Bundle0359.v1
private theorem check2873 : test 2873 Bundle0359.v1 (EdenMoment.prices 2873) pk2873.result = true := by decide +kernel
theorem ok2873 : Done EdenMoment.prices 2873 := ⟨Bundle0359.v1,pk2873,check2873⟩

private noncomputable def pk2874 : Packet EdenMoment.prices 2874 Bundle0359.v2 :=
  witness% EdenMoment.prices 2874 Zone359.valid2 Bundle0359.v2
private theorem check2874 : test 2874 Bundle0359.v2 (EdenMoment.prices 2874) pk2874.result = true := by decide +kernel
theorem ok2874 : Done EdenMoment.prices 2874 := ⟨Bundle0359.v2,pk2874,check2874⟩

private noncomputable def pk2875 : Packet EdenMoment.prices 2875 Bundle0359.v3 :=
  witness% EdenMoment.prices 2875 Zone359.valid3 Bundle0359.v3
private theorem check2875 : test 2875 Bundle0359.v3 (EdenMoment.prices 2875) pk2875.result = true := by decide +kernel
theorem ok2875 : Done EdenMoment.prices 2875 := ⟨Bundle0359.v3,pk2875,check2875⟩
theorem ready : Complete prices 2872 2876 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2872) (EdenMoment.single ok2873)) (EdenMoment.merge (EdenMoment.single ok2874) (EdenMoment.single ok2875)))
end TiltSeg0718
#print axioms TiltSeg0718.ready
