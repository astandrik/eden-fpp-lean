import TiltDB
import TiltImport
import Zone0404
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0808

private noncomputable def pk3232 : Packet EdenMoment.prices 3232 Bundle0404.v0 :=
  witness% EdenMoment.prices 3232 Zone404.valid0 Bundle0404.v0
private theorem check3232 : test 3232 Bundle0404.v0 (EdenMoment.prices 3232) pk3232.result = true := by decide +kernel
theorem ok3232 : Done EdenMoment.prices 3232 := ⟨Bundle0404.v0,pk3232,check3232⟩

private noncomputable def pk3233 : Packet EdenMoment.prices 3233 Bundle0404.v1 :=
  witness% EdenMoment.prices 3233 Zone404.valid1 Bundle0404.v1
private theorem check3233 : test 3233 Bundle0404.v1 (EdenMoment.prices 3233) pk3233.result = true := by decide +kernel
theorem ok3233 : Done EdenMoment.prices 3233 := ⟨Bundle0404.v1,pk3233,check3233⟩

private noncomputable def pk3234 : Packet EdenMoment.prices 3234 Bundle0404.v2 :=
  witness% EdenMoment.prices 3234 Zone404.valid2 Bundle0404.v2
private theorem check3234 : test 3234 Bundle0404.v2 (EdenMoment.prices 3234) pk3234.result = true := by decide +kernel
theorem ok3234 : Done EdenMoment.prices 3234 := ⟨Bundle0404.v2,pk3234,check3234⟩

private noncomputable def pk3235 : Packet EdenMoment.prices 3235 Bundle0404.v3 :=
  witness% EdenMoment.prices 3235 Zone404.valid3 Bundle0404.v3
private theorem check3235 : test 3235 Bundle0404.v3 (EdenMoment.prices 3235) pk3235.result = true := by decide +kernel
theorem ok3235 : Done EdenMoment.prices 3235 := ⟨Bundle0404.v3,pk3235,check3235⟩
theorem ready : Complete prices 3232 3236 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3232) (EdenMoment.single ok3233)) (EdenMoment.merge (EdenMoment.single ok3234) (EdenMoment.single ok3235)))
end TiltSeg0808
#print axioms TiltSeg0808.ready
