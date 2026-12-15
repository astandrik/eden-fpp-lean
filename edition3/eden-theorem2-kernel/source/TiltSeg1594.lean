import TiltDB
import TiltImport
import Zone0797
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1594

private noncomputable def pk6376 : Packet EdenMoment.prices 6376 Bundle0797.v0 :=
  witness% EdenMoment.prices 6376 Zone797.valid0 Bundle0797.v0
private theorem check6376 : test 6376 Bundle0797.v0 (EdenMoment.prices 6376) pk6376.result = true := by decide +kernel
theorem ok6376 : Done EdenMoment.prices 6376 := ⟨Bundle0797.v0,pk6376,check6376⟩

private noncomputable def pk6377 : Packet EdenMoment.prices 6377 Bundle0797.v1 :=
  witness% EdenMoment.prices 6377 Zone797.valid1 Bundle0797.v1
private theorem check6377 : test 6377 Bundle0797.v1 (EdenMoment.prices 6377) pk6377.result = true := by decide +kernel
theorem ok6377 : Done EdenMoment.prices 6377 := ⟨Bundle0797.v1,pk6377,check6377⟩

private noncomputable def pk6378 : Packet EdenMoment.prices 6378 Bundle0797.v2 :=
  witness% EdenMoment.prices 6378 Zone797.valid2 Bundle0797.v2
private theorem check6378 : test 6378 Bundle0797.v2 (EdenMoment.prices 6378) pk6378.result = true := by decide +kernel
theorem ok6378 : Done EdenMoment.prices 6378 := ⟨Bundle0797.v2,pk6378,check6378⟩

private noncomputable def pk6379 : Packet EdenMoment.prices 6379 Bundle0797.v3 :=
  witness% EdenMoment.prices 6379 Zone797.valid3 Bundle0797.v3
private theorem check6379 : test 6379 Bundle0797.v3 (EdenMoment.prices 6379) pk6379.result = true := by decide +kernel
theorem ok6379 : Done EdenMoment.prices 6379 := ⟨Bundle0797.v3,pk6379,check6379⟩
theorem ready : Complete prices 6376 6380 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6376) (EdenMoment.single ok6377)) (EdenMoment.merge (EdenMoment.single ok6378) (EdenMoment.single ok6379)))
end TiltSeg1594
#print axioms TiltSeg1594.ready
