import TiltDB
import TiltImport
import Zone0304
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0608

private noncomputable def pk2432 : Packet EdenMoment.prices 2432 Bundle0304.v0 :=
  witness% EdenMoment.prices 2432 Zone304.valid0 Bundle0304.v0
private theorem check2432 : test 2432 Bundle0304.v0 (EdenMoment.prices 2432) pk2432.result = true := by decide +kernel
theorem ok2432 : Done EdenMoment.prices 2432 := ⟨Bundle0304.v0,pk2432,check2432⟩

private noncomputable def pk2433 : Packet EdenMoment.prices 2433 Bundle0304.v1 :=
  witness% EdenMoment.prices 2433 Zone304.valid1 Bundle0304.v1
private theorem check2433 : test 2433 Bundle0304.v1 (EdenMoment.prices 2433) pk2433.result = true := by decide +kernel
theorem ok2433 : Done EdenMoment.prices 2433 := ⟨Bundle0304.v1,pk2433,check2433⟩

private noncomputable def pk2434 : Packet EdenMoment.prices 2434 Bundle0304.v2 :=
  witness% EdenMoment.prices 2434 Zone304.valid2 Bundle0304.v2
private theorem check2434 : test 2434 Bundle0304.v2 (EdenMoment.prices 2434) pk2434.result = true := by decide +kernel
theorem ok2434 : Done EdenMoment.prices 2434 := ⟨Bundle0304.v2,pk2434,check2434⟩

private noncomputable def pk2435 : Packet EdenMoment.prices 2435 Bundle0304.v3 :=
  witness% EdenMoment.prices 2435 Zone304.valid3 Bundle0304.v3
private theorem check2435 : test 2435 Bundle0304.v3 (EdenMoment.prices 2435) pk2435.result = true := by decide +kernel
theorem ok2435 : Done EdenMoment.prices 2435 := ⟨Bundle0304.v3,pk2435,check2435⟩
theorem ready : Complete prices 2432 2436 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2432) (EdenMoment.single ok2433)) (EdenMoment.merge (EdenMoment.single ok2434) (EdenMoment.single ok2435)))
end TiltSeg0608
#print axioms TiltSeg0608.ready
