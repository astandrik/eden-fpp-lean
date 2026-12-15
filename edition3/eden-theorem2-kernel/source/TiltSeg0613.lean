import TiltDB
import TiltImport
import Zone0306
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0613

private noncomputable def pk2452 : Packet EdenMoment.prices 2452 Bundle0306.v4 :=
  witness% EdenMoment.prices 2452 Zone306.valid4 Bundle0306.v4
private theorem check2452 : test 2452 Bundle0306.v4 (EdenMoment.prices 2452) pk2452.result = true := by decide +kernel
theorem ok2452 : Done EdenMoment.prices 2452 := ⟨Bundle0306.v4,pk2452,check2452⟩

private noncomputable def pk2453 : Packet EdenMoment.prices 2453 Bundle0306.v5 :=
  witness% EdenMoment.prices 2453 Zone306.valid5 Bundle0306.v5
private theorem check2453 : test 2453 Bundle0306.v5 (EdenMoment.prices 2453) pk2453.result = true := by decide +kernel
theorem ok2453 : Done EdenMoment.prices 2453 := ⟨Bundle0306.v5,pk2453,check2453⟩

private noncomputable def pk2454 : Packet EdenMoment.prices 2454 Bundle0306.v6 :=
  witness% EdenMoment.prices 2454 Zone306.valid6 Bundle0306.v6
private theorem check2454 : test 2454 Bundle0306.v6 (EdenMoment.prices 2454) pk2454.result = true := by decide +kernel
theorem ok2454 : Done EdenMoment.prices 2454 := ⟨Bundle0306.v6,pk2454,check2454⟩

private noncomputable def pk2455 : Packet EdenMoment.prices 2455 Bundle0306.v7 :=
  witness% EdenMoment.prices 2455 Zone306.valid7 Bundle0306.v7
private theorem check2455 : test 2455 Bundle0306.v7 (EdenMoment.prices 2455) pk2455.result = true := by decide +kernel
theorem ok2455 : Done EdenMoment.prices 2455 := ⟨Bundle0306.v7,pk2455,check2455⟩
theorem ready : Complete prices 2452 2456 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2452) (EdenMoment.single ok2453)) (EdenMoment.merge (EdenMoment.single ok2454) (EdenMoment.single ok2455)))
end TiltSeg0613
#print axioms TiltSeg0613.ready
