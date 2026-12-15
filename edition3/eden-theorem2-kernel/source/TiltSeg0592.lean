import TiltDB
import TiltImport
import Zone0296
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0592

private noncomputable def pk2368 : Packet EdenMoment.prices 2368 Bundle0296.v0 :=
  witness% EdenMoment.prices 2368 Zone296.valid0 Bundle0296.v0
private theorem check2368 : test 2368 Bundle0296.v0 (EdenMoment.prices 2368) pk2368.result = true := by decide +kernel
theorem ok2368 : Done EdenMoment.prices 2368 := ⟨Bundle0296.v0,pk2368,check2368⟩

private noncomputable def pk2369 : Packet EdenMoment.prices 2369 Bundle0296.v1 :=
  witness% EdenMoment.prices 2369 Zone296.valid1 Bundle0296.v1
private theorem check2369 : test 2369 Bundle0296.v1 (EdenMoment.prices 2369) pk2369.result = true := by decide +kernel
theorem ok2369 : Done EdenMoment.prices 2369 := ⟨Bundle0296.v1,pk2369,check2369⟩

private noncomputable def pk2370 : Packet EdenMoment.prices 2370 Bundle0296.v2 :=
  witness% EdenMoment.prices 2370 Zone296.valid2 Bundle0296.v2
private theorem check2370 : test 2370 Bundle0296.v2 (EdenMoment.prices 2370) pk2370.result = true := by decide +kernel
theorem ok2370 : Done EdenMoment.prices 2370 := ⟨Bundle0296.v2,pk2370,check2370⟩

private noncomputable def pk2371 : Packet EdenMoment.prices 2371 Bundle0296.v3 :=
  witness% EdenMoment.prices 2371 Zone296.valid3 Bundle0296.v3
private theorem check2371 : test 2371 Bundle0296.v3 (EdenMoment.prices 2371) pk2371.result = true := by decide +kernel
theorem ok2371 : Done EdenMoment.prices 2371 := ⟨Bundle0296.v3,pk2371,check2371⟩
theorem ready : Complete prices 2368 2372 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2368) (EdenMoment.single ok2369)) (EdenMoment.merge (EdenMoment.single ok2370) (EdenMoment.single ok2371)))
end TiltSeg0592
#print axioms TiltSeg0592.ready
