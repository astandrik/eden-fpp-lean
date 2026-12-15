import TiltDB
import TiltImport
import Zone0381
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0762

private noncomputable def pk3048 : Packet EdenMoment.prices 3048 Bundle0381.v0 :=
  witness% EdenMoment.prices 3048 Zone381.valid0 Bundle0381.v0
private theorem check3048 : test 3048 Bundle0381.v0 (EdenMoment.prices 3048) pk3048.result = true := by decide +kernel
theorem ok3048 : Done EdenMoment.prices 3048 := ⟨Bundle0381.v0,pk3048,check3048⟩

private noncomputable def pk3049 : Packet EdenMoment.prices 3049 Bundle0381.v1 :=
  witness% EdenMoment.prices 3049 Zone381.valid1 Bundle0381.v1
private theorem check3049 : test 3049 Bundle0381.v1 (EdenMoment.prices 3049) pk3049.result = true := by decide +kernel
theorem ok3049 : Done EdenMoment.prices 3049 := ⟨Bundle0381.v1,pk3049,check3049⟩

private noncomputable def pk3050 : Packet EdenMoment.prices 3050 Bundle0381.v2 :=
  witness% EdenMoment.prices 3050 Zone381.valid2 Bundle0381.v2
private theorem check3050 : test 3050 Bundle0381.v2 (EdenMoment.prices 3050) pk3050.result = true := by decide +kernel
theorem ok3050 : Done EdenMoment.prices 3050 := ⟨Bundle0381.v2,pk3050,check3050⟩

private noncomputable def pk3051 : Packet EdenMoment.prices 3051 Bundle0381.v3 :=
  witness% EdenMoment.prices 3051 Zone381.valid3 Bundle0381.v3
private theorem check3051 : test 3051 Bundle0381.v3 (EdenMoment.prices 3051) pk3051.result = true := by decide +kernel
theorem ok3051 : Done EdenMoment.prices 3051 := ⟨Bundle0381.v3,pk3051,check3051⟩
theorem ready : Complete prices 3048 3052 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3048) (EdenMoment.single ok3049)) (EdenMoment.merge (EdenMoment.single ok3050) (EdenMoment.single ok3051)))
end TiltSeg0762
#print axioms TiltSeg0762.ready
