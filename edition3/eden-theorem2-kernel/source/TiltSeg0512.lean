import TiltDB
import TiltImport
import Zone0256
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0512

private noncomputable def pk2048 : Packet EdenMoment.prices 2048 Bundle0256.v0 :=
  witness% EdenMoment.prices 2048 Zone256.valid0 Bundle0256.v0
private theorem check2048 : test 2048 Bundle0256.v0 (EdenMoment.prices 2048) pk2048.result = true := by decide +kernel
theorem ok2048 : Done EdenMoment.prices 2048 := ⟨Bundle0256.v0,pk2048,check2048⟩

private noncomputable def pk2049 : Packet EdenMoment.prices 2049 Bundle0256.v1 :=
  witness% EdenMoment.prices 2049 Zone256.valid1 Bundle0256.v1
private theorem check2049 : test 2049 Bundle0256.v1 (EdenMoment.prices 2049) pk2049.result = true := by decide +kernel
theorem ok2049 : Done EdenMoment.prices 2049 := ⟨Bundle0256.v1,pk2049,check2049⟩

private noncomputable def pk2050 : Packet EdenMoment.prices 2050 Bundle0256.v2 :=
  witness% EdenMoment.prices 2050 Zone256.valid2 Bundle0256.v2
private theorem check2050 : test 2050 Bundle0256.v2 (EdenMoment.prices 2050) pk2050.result = true := by decide +kernel
theorem ok2050 : Done EdenMoment.prices 2050 := ⟨Bundle0256.v2,pk2050,check2050⟩

private noncomputable def pk2051 : Packet EdenMoment.prices 2051 Bundle0256.v3 :=
  witness% EdenMoment.prices 2051 Zone256.valid3 Bundle0256.v3
private theorem check2051 : test 2051 Bundle0256.v3 (EdenMoment.prices 2051) pk2051.result = true := by decide +kernel
theorem ok2051 : Done EdenMoment.prices 2051 := ⟨Bundle0256.v3,pk2051,check2051⟩
theorem ready : Complete prices 2048 2052 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2048) (EdenMoment.single ok2049)) (EdenMoment.merge (EdenMoment.single ok2050) (EdenMoment.single ok2051)))
end TiltSeg0512
#print axioms TiltSeg0512.ready
