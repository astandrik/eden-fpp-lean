import TiltDB
import TiltImport
import Zone0056
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0113

private noncomputable def pk452 : Packet EdenMoment.prices 452 Bundle0056.v4 :=
  witness% EdenMoment.prices 452 Zone56.valid4 Bundle0056.v4
private theorem check452 : test 452 Bundle0056.v4 (EdenMoment.prices 452) pk452.result = true := by decide +kernel
theorem ok452 : Done EdenMoment.prices 452 := ⟨Bundle0056.v4,pk452,check452⟩

private noncomputable def pk453 : Packet EdenMoment.prices 453 Bundle0056.v5 :=
  witness% EdenMoment.prices 453 Zone56.valid5 Bundle0056.v5
private theorem check453 : test 453 Bundle0056.v5 (EdenMoment.prices 453) pk453.result = true := by decide +kernel
theorem ok453 : Done EdenMoment.prices 453 := ⟨Bundle0056.v5,pk453,check453⟩

private noncomputable def pk454 : Packet EdenMoment.prices 454 Bundle0056.v6 :=
  witness% EdenMoment.prices 454 Zone56.valid6 Bundle0056.v6
private theorem check454 : test 454 Bundle0056.v6 (EdenMoment.prices 454) pk454.result = true := by decide +kernel
theorem ok454 : Done EdenMoment.prices 454 := ⟨Bundle0056.v6,pk454,check454⟩

private noncomputable def pk455 : Packet EdenMoment.prices 455 Bundle0056.v7 :=
  witness% EdenMoment.prices 455 Zone56.valid7 Bundle0056.v7
private theorem check455 : test 455 Bundle0056.v7 (EdenMoment.prices 455) pk455.result = true := by decide +kernel
theorem ok455 : Done EdenMoment.prices 455 := ⟨Bundle0056.v7,pk455,check455⟩
theorem ready : Complete prices 452 456 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok452) (EdenMoment.single ok453)) (EdenMoment.merge (EdenMoment.single ok454) (EdenMoment.single ok455)))
end TiltSeg0113
#print axioms TiltSeg0113.ready
