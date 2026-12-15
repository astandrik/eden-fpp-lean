import TiltDB
import TiltImport
import Zone0685
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1371

private noncomputable def pk5484 : Packet EdenMoment.prices 5484 Bundle0685.v4 :=
  witness% EdenMoment.prices 5484 Zone685.valid4 Bundle0685.v4
private theorem check5484 : test 5484 Bundle0685.v4 (EdenMoment.prices 5484) pk5484.result = true := by decide +kernel
theorem ok5484 : Done EdenMoment.prices 5484 := ⟨Bundle0685.v4,pk5484,check5484⟩

private noncomputable def pk5485 : Packet EdenMoment.prices 5485 Bundle0685.v5 :=
  witness% EdenMoment.prices 5485 Zone685.valid5 Bundle0685.v5
private theorem check5485 : test 5485 Bundle0685.v5 (EdenMoment.prices 5485) pk5485.result = true := by decide +kernel
theorem ok5485 : Done EdenMoment.prices 5485 := ⟨Bundle0685.v5,pk5485,check5485⟩

private noncomputable def pk5486 : Packet EdenMoment.prices 5486 Bundle0685.v6 :=
  witness% EdenMoment.prices 5486 Zone685.valid6 Bundle0685.v6
private theorem check5486 : test 5486 Bundle0685.v6 (EdenMoment.prices 5486) pk5486.result = true := by decide +kernel
theorem ok5486 : Done EdenMoment.prices 5486 := ⟨Bundle0685.v6,pk5486,check5486⟩

private noncomputable def pk5487 : Packet EdenMoment.prices 5487 Bundle0685.v7 :=
  witness% EdenMoment.prices 5487 Zone685.valid7 Bundle0685.v7
private theorem check5487 : test 5487 Bundle0685.v7 (EdenMoment.prices 5487) pk5487.result = true := by decide +kernel
theorem ok5487 : Done EdenMoment.prices 5487 := ⟨Bundle0685.v7,pk5487,check5487⟩
theorem ready : Complete prices 5484 5488 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5484) (EdenMoment.single ok5485)) (EdenMoment.merge (EdenMoment.single ok5486) (EdenMoment.single ok5487)))
end TiltSeg1371
#print axioms TiltSeg1371.ready
