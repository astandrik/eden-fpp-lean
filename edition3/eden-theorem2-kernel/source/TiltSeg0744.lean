import TiltDB
import TiltImport
import Zone0372
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0744

private noncomputable def pk2976 : Packet EdenMoment.prices 2976 Bundle0372.v0 :=
  witness% EdenMoment.prices 2976 Zone372.valid0 Bundle0372.v0
private theorem check2976 : test 2976 Bundle0372.v0 (EdenMoment.prices 2976) pk2976.result = true := by decide +kernel
theorem ok2976 : Done EdenMoment.prices 2976 := ⟨Bundle0372.v0,pk2976,check2976⟩

private noncomputable def pk2977 : Packet EdenMoment.prices 2977 Bundle0372.v1 :=
  witness% EdenMoment.prices 2977 Zone372.valid1 Bundle0372.v1
private theorem check2977 : test 2977 Bundle0372.v1 (EdenMoment.prices 2977) pk2977.result = true := by decide +kernel
theorem ok2977 : Done EdenMoment.prices 2977 := ⟨Bundle0372.v1,pk2977,check2977⟩

private noncomputable def pk2978 : Packet EdenMoment.prices 2978 Bundle0372.v2 :=
  witness% EdenMoment.prices 2978 Zone372.valid2 Bundle0372.v2
private theorem check2978 : test 2978 Bundle0372.v2 (EdenMoment.prices 2978) pk2978.result = true := by decide +kernel
theorem ok2978 : Done EdenMoment.prices 2978 := ⟨Bundle0372.v2,pk2978,check2978⟩

private noncomputable def pk2979 : Packet EdenMoment.prices 2979 Bundle0372.v3 :=
  witness% EdenMoment.prices 2979 Zone372.valid3 Bundle0372.v3
private theorem check2979 : test 2979 Bundle0372.v3 (EdenMoment.prices 2979) pk2979.result = true := by decide +kernel
theorem ok2979 : Done EdenMoment.prices 2979 := ⟨Bundle0372.v3,pk2979,check2979⟩
theorem ready : Complete prices 2976 2980 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2976) (EdenMoment.single ok2977)) (EdenMoment.merge (EdenMoment.single ok2978) (EdenMoment.single ok2979)))
end TiltSeg0744
#print axioms TiltSeg0744.ready
