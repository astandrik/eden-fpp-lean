import TiltDB
import TiltImport
import Zone0806
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1613

private noncomputable def pk6452 : Packet EdenMoment.prices 6452 Bundle0806.v4 :=
  witness% EdenMoment.prices 6452 Zone806.valid4 Bundle0806.v4
private theorem check6452 : test 6452 Bundle0806.v4 (EdenMoment.prices 6452) pk6452.result = true := by decide +kernel
theorem ok6452 : Done EdenMoment.prices 6452 := ⟨Bundle0806.v4,pk6452,check6452⟩

private noncomputable def pk6453 : Packet EdenMoment.prices 6453 Bundle0806.v5 :=
  witness% EdenMoment.prices 6453 Zone806.valid5 Bundle0806.v5
private theorem check6453 : test 6453 Bundle0806.v5 (EdenMoment.prices 6453) pk6453.result = true := by decide +kernel
theorem ok6453 : Done EdenMoment.prices 6453 := ⟨Bundle0806.v5,pk6453,check6453⟩

private noncomputable def pk6454 : Packet EdenMoment.prices 6454 Bundle0806.v6 :=
  witness% EdenMoment.prices 6454 Zone806.valid6 Bundle0806.v6
private theorem check6454 : test 6454 Bundle0806.v6 (EdenMoment.prices 6454) pk6454.result = true := by decide +kernel
theorem ok6454 : Done EdenMoment.prices 6454 := ⟨Bundle0806.v6,pk6454,check6454⟩

private noncomputable def pk6455 : Packet EdenMoment.prices 6455 Bundle0806.v7 :=
  witness% EdenMoment.prices 6455 Zone806.valid7 Bundle0806.v7
private theorem check6455 : test 6455 Bundle0806.v7 (EdenMoment.prices 6455) pk6455.result = true := by decide +kernel
theorem ok6455 : Done EdenMoment.prices 6455 := ⟨Bundle0806.v7,pk6455,check6455⟩
theorem ready : Complete prices 6452 6456 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6452) (EdenMoment.single ok6453)) (EdenMoment.merge (EdenMoment.single ok6454) (EdenMoment.single ok6455)))
end TiltSeg1613
#print axioms TiltSeg1613.ready
