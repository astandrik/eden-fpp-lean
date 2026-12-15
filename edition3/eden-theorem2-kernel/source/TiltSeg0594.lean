import TiltDB
import TiltImport
import Zone0297
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0594

private noncomputable def pk2376 : Packet EdenMoment.prices 2376 Bundle0297.v0 :=
  witness% EdenMoment.prices 2376 Zone297.valid0 Bundle0297.v0
private theorem check2376 : test 2376 Bundle0297.v0 (EdenMoment.prices 2376) pk2376.result = true := by decide +kernel
theorem ok2376 : Done EdenMoment.prices 2376 := ⟨Bundle0297.v0,pk2376,check2376⟩

private noncomputable def pk2377 : Packet EdenMoment.prices 2377 Bundle0297.v1 :=
  witness% EdenMoment.prices 2377 Zone297.valid1 Bundle0297.v1
private theorem check2377 : test 2377 Bundle0297.v1 (EdenMoment.prices 2377) pk2377.result = true := by decide +kernel
theorem ok2377 : Done EdenMoment.prices 2377 := ⟨Bundle0297.v1,pk2377,check2377⟩

private noncomputable def pk2378 : Packet EdenMoment.prices 2378 Bundle0297.v2 :=
  witness% EdenMoment.prices 2378 Zone297.valid2 Bundle0297.v2
private theorem check2378 : test 2378 Bundle0297.v2 (EdenMoment.prices 2378) pk2378.result = true := by decide +kernel
theorem ok2378 : Done EdenMoment.prices 2378 := ⟨Bundle0297.v2,pk2378,check2378⟩

private noncomputable def pk2379 : Packet EdenMoment.prices 2379 Bundle0297.v3 :=
  witness% EdenMoment.prices 2379 Zone297.valid3 Bundle0297.v3
private theorem check2379 : test 2379 Bundle0297.v3 (EdenMoment.prices 2379) pk2379.result = true := by decide +kernel
theorem ok2379 : Done EdenMoment.prices 2379 := ⟨Bundle0297.v3,pk2379,check2379⟩
theorem ready : Complete prices 2376 2380 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2376) (EdenMoment.single ok2377)) (EdenMoment.merge (EdenMoment.single ok2378) (EdenMoment.single ok2379)))
end TiltSeg0594
#print axioms TiltSeg0594.ready
