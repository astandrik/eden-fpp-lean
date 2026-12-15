import TiltDB
import TiltImport
import Zone0653
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1307

private noncomputable def pk5228 : Packet EdenMoment.prices 5228 Bundle0653.v4 :=
  witness% EdenMoment.prices 5228 Zone653.valid4 Bundle0653.v4
private theorem check5228 : test 5228 Bundle0653.v4 (EdenMoment.prices 5228) pk5228.result = true := by decide +kernel
theorem ok5228 : Done EdenMoment.prices 5228 := ⟨Bundle0653.v4,pk5228,check5228⟩

private noncomputable def pk5229 : Packet EdenMoment.prices 5229 Bundle0653.v5 :=
  witness% EdenMoment.prices 5229 Zone653.valid5 Bundle0653.v5
private theorem check5229 : test 5229 Bundle0653.v5 (EdenMoment.prices 5229) pk5229.result = true := by decide +kernel
theorem ok5229 : Done EdenMoment.prices 5229 := ⟨Bundle0653.v5,pk5229,check5229⟩

private noncomputable def pk5230 : Packet EdenMoment.prices 5230 Bundle0653.v6 :=
  witness% EdenMoment.prices 5230 Zone653.valid6 Bundle0653.v6
private theorem check5230 : test 5230 Bundle0653.v6 (EdenMoment.prices 5230) pk5230.result = true := by decide +kernel
theorem ok5230 : Done EdenMoment.prices 5230 := ⟨Bundle0653.v6,pk5230,check5230⟩

private noncomputable def pk5231 : Packet EdenMoment.prices 5231 Bundle0653.v7 :=
  witness% EdenMoment.prices 5231 Zone653.valid7 Bundle0653.v7
private theorem check5231 : test 5231 Bundle0653.v7 (EdenMoment.prices 5231) pk5231.result = true := by decide +kernel
theorem ok5231 : Done EdenMoment.prices 5231 := ⟨Bundle0653.v7,pk5231,check5231⟩
theorem ready : Complete prices 5228 5232 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5228) (EdenMoment.single ok5229)) (EdenMoment.merge (EdenMoment.single ok5230) (EdenMoment.single ok5231)))
end TiltSeg1307
#print axioms TiltSeg1307.ready
