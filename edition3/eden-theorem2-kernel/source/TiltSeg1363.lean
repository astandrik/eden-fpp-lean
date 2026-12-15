import TiltDB
import TiltImport
import Zone0681
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1363

private noncomputable def pk5452 : Packet EdenMoment.prices 5452 Bundle0681.v4 :=
  witness% EdenMoment.prices 5452 Zone681.valid4 Bundle0681.v4
private theorem check5452 : test 5452 Bundle0681.v4 (EdenMoment.prices 5452) pk5452.result = true := by decide +kernel
theorem ok5452 : Done EdenMoment.prices 5452 := ⟨Bundle0681.v4,pk5452,check5452⟩

private noncomputable def pk5453 : Packet EdenMoment.prices 5453 Bundle0681.v5 :=
  witness% EdenMoment.prices 5453 Zone681.valid5 Bundle0681.v5
private theorem check5453 : test 5453 Bundle0681.v5 (EdenMoment.prices 5453) pk5453.result = true := by decide +kernel
theorem ok5453 : Done EdenMoment.prices 5453 := ⟨Bundle0681.v5,pk5453,check5453⟩

private noncomputable def pk5454 : Packet EdenMoment.prices 5454 Bundle0681.v6 :=
  witness% EdenMoment.prices 5454 Zone681.valid6 Bundle0681.v6
private theorem check5454 : test 5454 Bundle0681.v6 (EdenMoment.prices 5454) pk5454.result = true := by decide +kernel
theorem ok5454 : Done EdenMoment.prices 5454 := ⟨Bundle0681.v6,pk5454,check5454⟩

private noncomputable def pk5455 : Packet EdenMoment.prices 5455 Bundle0681.v7 :=
  witness% EdenMoment.prices 5455 Zone681.valid7 Bundle0681.v7
private theorem check5455 : test 5455 Bundle0681.v7 (EdenMoment.prices 5455) pk5455.result = true := by decide +kernel
theorem ok5455 : Done EdenMoment.prices 5455 := ⟨Bundle0681.v7,pk5455,check5455⟩
theorem ready : Complete prices 5452 5456 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5452) (EdenMoment.single ok5453)) (EdenMoment.merge (EdenMoment.single ok5454) (EdenMoment.single ok5455)))
end TiltSeg1363
#print axioms TiltSeg1363.ready
