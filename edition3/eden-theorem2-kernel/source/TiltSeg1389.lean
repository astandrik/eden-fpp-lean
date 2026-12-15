import TiltDB
import TiltImport
import Zone0694
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1389

private noncomputable def pk5556 : Packet EdenMoment.prices 5556 Bundle0694.v4 :=
  witness% EdenMoment.prices 5556 Zone694.valid4 Bundle0694.v4
private theorem check5556 : test 5556 Bundle0694.v4 (EdenMoment.prices 5556) pk5556.result = true := by decide +kernel
theorem ok5556 : Done EdenMoment.prices 5556 := ⟨Bundle0694.v4,pk5556,check5556⟩

private noncomputable def pk5557 : Packet EdenMoment.prices 5557 Bundle0694.v5 :=
  witness% EdenMoment.prices 5557 Zone694.valid5 Bundle0694.v5
private theorem check5557 : test 5557 Bundle0694.v5 (EdenMoment.prices 5557) pk5557.result = true := by decide +kernel
theorem ok5557 : Done EdenMoment.prices 5557 := ⟨Bundle0694.v5,pk5557,check5557⟩

private noncomputable def pk5558 : Packet EdenMoment.prices 5558 Bundle0694.v6 :=
  witness% EdenMoment.prices 5558 Zone694.valid6 Bundle0694.v6
private theorem check5558 : test 5558 Bundle0694.v6 (EdenMoment.prices 5558) pk5558.result = true := by decide +kernel
theorem ok5558 : Done EdenMoment.prices 5558 := ⟨Bundle0694.v6,pk5558,check5558⟩

private noncomputable def pk5559 : Packet EdenMoment.prices 5559 Bundle0694.v7 :=
  witness% EdenMoment.prices 5559 Zone694.valid7 Bundle0694.v7
private theorem check5559 : test 5559 Bundle0694.v7 (EdenMoment.prices 5559) pk5559.result = true := by decide +kernel
theorem ok5559 : Done EdenMoment.prices 5559 := ⟨Bundle0694.v7,pk5559,check5559⟩
theorem ready : Complete prices 5556 5560 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5556) (EdenMoment.single ok5557)) (EdenMoment.merge (EdenMoment.single ok5558) (EdenMoment.single ok5559)))
end TiltSeg1389
#print axioms TiltSeg1389.ready
