import TiltDB
import TiltImport
import Zone0299
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0599

private noncomputable def pk2396 : Packet EdenMoment.prices 2396 Bundle0299.v4 :=
  witness% EdenMoment.prices 2396 Zone299.valid4 Bundle0299.v4
private theorem check2396 : test 2396 Bundle0299.v4 (EdenMoment.prices 2396) pk2396.result = true := by decide +kernel
theorem ok2396 : Done EdenMoment.prices 2396 := ⟨Bundle0299.v4,pk2396,check2396⟩

private noncomputable def pk2397 : Packet EdenMoment.prices 2397 Bundle0299.v5 :=
  witness% EdenMoment.prices 2397 Zone299.valid5 Bundle0299.v5
private theorem check2397 : test 2397 Bundle0299.v5 (EdenMoment.prices 2397) pk2397.result = true := by decide +kernel
theorem ok2397 : Done EdenMoment.prices 2397 := ⟨Bundle0299.v5,pk2397,check2397⟩

private noncomputable def pk2398 : Packet EdenMoment.prices 2398 Bundle0299.v6 :=
  witness% EdenMoment.prices 2398 Zone299.valid6 Bundle0299.v6
private theorem check2398 : test 2398 Bundle0299.v6 (EdenMoment.prices 2398) pk2398.result = true := by decide +kernel
theorem ok2398 : Done EdenMoment.prices 2398 := ⟨Bundle0299.v6,pk2398,check2398⟩

private noncomputable def pk2399 : Packet EdenMoment.prices 2399 Bundle0299.v7 :=
  witness% EdenMoment.prices 2399 Zone299.valid7 Bundle0299.v7
private theorem check2399 : test 2399 Bundle0299.v7 (EdenMoment.prices 2399) pk2399.result = true := by decide +kernel
theorem ok2399 : Done EdenMoment.prices 2399 := ⟨Bundle0299.v7,pk2399,check2399⟩
theorem ready : Complete prices 2396 2400 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2396) (EdenMoment.single ok2397)) (EdenMoment.merge (EdenMoment.single ok2398) (EdenMoment.single ok2399)))
end TiltSeg0599
#print axioms TiltSeg0599.ready
