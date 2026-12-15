import TiltDB
import TiltImport
import Zone0641
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1283

private noncomputable def pk5132 : Packet EdenMoment.prices 5132 Bundle0641.v4 :=
  witness% EdenMoment.prices 5132 Zone641.valid4 Bundle0641.v4
private theorem check5132 : test 5132 Bundle0641.v4 (EdenMoment.prices 5132) pk5132.result = true := by decide +kernel
theorem ok5132 : Done EdenMoment.prices 5132 := ⟨Bundle0641.v4,pk5132,check5132⟩

private noncomputable def pk5133 : Packet EdenMoment.prices 5133 Bundle0641.v5 :=
  witness% EdenMoment.prices 5133 Zone641.valid5 Bundle0641.v5
private theorem check5133 : test 5133 Bundle0641.v5 (EdenMoment.prices 5133) pk5133.result = true := by decide +kernel
theorem ok5133 : Done EdenMoment.prices 5133 := ⟨Bundle0641.v5,pk5133,check5133⟩

private noncomputable def pk5134 : Packet EdenMoment.prices 5134 Bundle0641.v6 :=
  witness% EdenMoment.prices 5134 Zone641.valid6 Bundle0641.v6
private theorem check5134 : test 5134 Bundle0641.v6 (EdenMoment.prices 5134) pk5134.result = true := by decide +kernel
theorem ok5134 : Done EdenMoment.prices 5134 := ⟨Bundle0641.v6,pk5134,check5134⟩

private noncomputable def pk5135 : Packet EdenMoment.prices 5135 Bundle0641.v7 :=
  witness% EdenMoment.prices 5135 Zone641.valid7 Bundle0641.v7
private theorem check5135 : test 5135 Bundle0641.v7 (EdenMoment.prices 5135) pk5135.result = true := by decide +kernel
theorem ok5135 : Done EdenMoment.prices 5135 := ⟨Bundle0641.v7,pk5135,check5135⟩
theorem ready : Complete prices 5132 5136 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5132) (EdenMoment.single ok5133)) (EdenMoment.merge (EdenMoment.single ok5134) (EdenMoment.single ok5135)))
end TiltSeg1283
#print axioms TiltSeg1283.ready
