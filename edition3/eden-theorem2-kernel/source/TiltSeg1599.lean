import TiltDB
import TiltImport
import Zone0799
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1599

private noncomputable def pk6396 : Packet EdenMoment.prices 6396 Bundle0799.v4 :=
  witness% EdenMoment.prices 6396 Zone799.valid4 Bundle0799.v4
private theorem check6396 : test 6396 Bundle0799.v4 (EdenMoment.prices 6396) pk6396.result = true := by decide +kernel
theorem ok6396 : Done EdenMoment.prices 6396 := ⟨Bundle0799.v4,pk6396,check6396⟩

private noncomputable def pk6397 : Packet EdenMoment.prices 6397 Bundle0799.v5 :=
  witness% EdenMoment.prices 6397 Zone799.valid5 Bundle0799.v5
private theorem check6397 : test 6397 Bundle0799.v5 (EdenMoment.prices 6397) pk6397.result = true := by decide +kernel
theorem ok6397 : Done EdenMoment.prices 6397 := ⟨Bundle0799.v5,pk6397,check6397⟩

private noncomputable def pk6398 : Packet EdenMoment.prices 6398 Bundle0799.v6 :=
  witness% EdenMoment.prices 6398 Zone799.valid6 Bundle0799.v6
private theorem check6398 : test 6398 Bundle0799.v6 (EdenMoment.prices 6398) pk6398.result = true := by decide +kernel
theorem ok6398 : Done EdenMoment.prices 6398 := ⟨Bundle0799.v6,pk6398,check6398⟩

private noncomputable def pk6399 : Packet EdenMoment.prices 6399 Bundle0799.v7 :=
  witness% EdenMoment.prices 6399 Zone799.valid7 Bundle0799.v7
private theorem check6399 : test 6399 Bundle0799.v7 (EdenMoment.prices 6399) pk6399.result = true := by decide +kernel
theorem ok6399 : Done EdenMoment.prices 6399 := ⟨Bundle0799.v7,pk6399,check6399⟩
theorem ready : Complete prices 6396 6400 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6396) (EdenMoment.single ok6397)) (EdenMoment.merge (EdenMoment.single ok6398) (EdenMoment.single ok6399)))
end TiltSeg1599
#print axioms TiltSeg1599.ready
