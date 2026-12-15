import TiltDB
import TiltImport
import Zone0047
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0094

private noncomputable def pk376 : Packet EdenMoment.prices 376 Bundle0047.v0 :=
  witness% EdenMoment.prices 376 Zone47.valid0 Bundle0047.v0
private theorem check376 : test 376 Bundle0047.v0 (EdenMoment.prices 376) pk376.result = true := by decide +kernel
theorem ok376 : Done EdenMoment.prices 376 := ⟨Bundle0047.v0,pk376,check376⟩

private noncomputable def pk377 : Packet EdenMoment.prices 377 Bundle0047.v1 :=
  witness% EdenMoment.prices 377 Zone47.valid1 Bundle0047.v1
private theorem check377 : test 377 Bundle0047.v1 (EdenMoment.prices 377) pk377.result = true := by decide +kernel
theorem ok377 : Done EdenMoment.prices 377 := ⟨Bundle0047.v1,pk377,check377⟩

private noncomputable def pk378 : Packet EdenMoment.prices 378 Bundle0047.v2 :=
  witness% EdenMoment.prices 378 Zone47.valid2 Bundle0047.v2
private theorem check378 : test 378 Bundle0047.v2 (EdenMoment.prices 378) pk378.result = true := by decide +kernel
theorem ok378 : Done EdenMoment.prices 378 := ⟨Bundle0047.v2,pk378,check378⟩

private noncomputable def pk379 : Packet EdenMoment.prices 379 Bundle0047.v3 :=
  witness% EdenMoment.prices 379 Zone47.valid3 Bundle0047.v3
private theorem check379 : test 379 Bundle0047.v3 (EdenMoment.prices 379) pk379.result = true := by decide +kernel
theorem ok379 : Done EdenMoment.prices 379 := ⟨Bundle0047.v3,pk379,check379⟩
theorem ready : Complete prices 376 380 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok376) (EdenMoment.single ok377)) (EdenMoment.merge (EdenMoment.single ok378) (EdenMoment.single ok379)))
end TiltSeg0094
#print axioms TiltSeg0094.ready
