import TiltDB
import TiltImport
import Zone0369
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0738

private noncomputable def pk2952 : Packet EdenMoment.prices 2952 Bundle0369.v0 :=
  witness% EdenMoment.prices 2952 Zone369.valid0 Bundle0369.v0
private theorem check2952 : test 2952 Bundle0369.v0 (EdenMoment.prices 2952) pk2952.result = true := by decide +kernel
theorem ok2952 : Done EdenMoment.prices 2952 := ⟨Bundle0369.v0,pk2952,check2952⟩

private noncomputable def pk2953 : Packet EdenMoment.prices 2953 Bundle0369.v1 :=
  witness% EdenMoment.prices 2953 Zone369.valid1 Bundle0369.v1
private theorem check2953 : test 2953 Bundle0369.v1 (EdenMoment.prices 2953) pk2953.result = true := by decide +kernel
theorem ok2953 : Done EdenMoment.prices 2953 := ⟨Bundle0369.v1,pk2953,check2953⟩

private noncomputable def pk2954 : Packet EdenMoment.prices 2954 Bundle0369.v2 :=
  witness% EdenMoment.prices 2954 Zone369.valid2 Bundle0369.v2
private theorem check2954 : test 2954 Bundle0369.v2 (EdenMoment.prices 2954) pk2954.result = true := by decide +kernel
theorem ok2954 : Done EdenMoment.prices 2954 := ⟨Bundle0369.v2,pk2954,check2954⟩

private noncomputable def pk2955 : Packet EdenMoment.prices 2955 Bundle0369.v3 :=
  witness% EdenMoment.prices 2955 Zone369.valid3 Bundle0369.v3
private theorem check2955 : test 2955 Bundle0369.v3 (EdenMoment.prices 2955) pk2955.result = true := by decide +kernel
theorem ok2955 : Done EdenMoment.prices 2955 := ⟨Bundle0369.v3,pk2955,check2955⟩
theorem ready : Complete prices 2952 2956 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2952) (EdenMoment.single ok2953)) (EdenMoment.merge (EdenMoment.single ok2954) (EdenMoment.single ok2955)))
end TiltSeg0738
#print axioms TiltSeg0738.ready
