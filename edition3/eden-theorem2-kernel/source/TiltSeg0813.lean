import TiltDB
import TiltImport
import Zone0406
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0813

private noncomputable def pk3252 : Packet EdenMoment.prices 3252 Bundle0406.v4 :=
  witness% EdenMoment.prices 3252 Zone406.valid4 Bundle0406.v4
private theorem check3252 : test 3252 Bundle0406.v4 (EdenMoment.prices 3252) pk3252.result = true := by decide +kernel
theorem ok3252 : Done EdenMoment.prices 3252 := ⟨Bundle0406.v4,pk3252,check3252⟩

private noncomputable def pk3253 : Packet EdenMoment.prices 3253 Bundle0406.v5 :=
  witness% EdenMoment.prices 3253 Zone406.valid5 Bundle0406.v5
private theorem check3253 : test 3253 Bundle0406.v5 (EdenMoment.prices 3253) pk3253.result = true := by decide +kernel
theorem ok3253 : Done EdenMoment.prices 3253 := ⟨Bundle0406.v5,pk3253,check3253⟩

private noncomputable def pk3254 : Packet EdenMoment.prices 3254 Bundle0406.v6 :=
  witness% EdenMoment.prices 3254 Zone406.valid6 Bundle0406.v6
private theorem check3254 : test 3254 Bundle0406.v6 (EdenMoment.prices 3254) pk3254.result = true := by decide +kernel
theorem ok3254 : Done EdenMoment.prices 3254 := ⟨Bundle0406.v6,pk3254,check3254⟩

private noncomputable def pk3255 : Packet EdenMoment.prices 3255 Bundle0406.v7 :=
  witness% EdenMoment.prices 3255 Zone406.valid7 Bundle0406.v7
private theorem check3255 : test 3255 Bundle0406.v7 (EdenMoment.prices 3255) pk3255.result = true := by decide +kernel
theorem ok3255 : Done EdenMoment.prices 3255 := ⟨Bundle0406.v7,pk3255,check3255⟩
theorem ready : Complete prices 3252 3256 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3252) (EdenMoment.single ok3253)) (EdenMoment.merge (EdenMoment.single ok3254) (EdenMoment.single ok3255)))
end TiltSeg0813
#print axioms TiltSeg0813.ready
