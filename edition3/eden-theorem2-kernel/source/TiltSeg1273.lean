import TiltDB
import TiltImport
import Zone0636
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1273

private noncomputable def pk5092 : Packet EdenMoment.prices 5092 Bundle0636.v4 :=
  witness% EdenMoment.prices 5092 Zone636.valid4 Bundle0636.v4
private theorem check5092 : test 5092 Bundle0636.v4 (EdenMoment.prices 5092) pk5092.result = true := by decide +kernel
theorem ok5092 : Done EdenMoment.prices 5092 := ⟨Bundle0636.v4,pk5092,check5092⟩

private noncomputable def pk5093 : Packet EdenMoment.prices 5093 Bundle0636.v5 :=
  witness% EdenMoment.prices 5093 Zone636.valid5 Bundle0636.v5
private theorem check5093 : test 5093 Bundle0636.v5 (EdenMoment.prices 5093) pk5093.result = true := by decide +kernel
theorem ok5093 : Done EdenMoment.prices 5093 := ⟨Bundle0636.v5,pk5093,check5093⟩

private noncomputable def pk5094 : Packet EdenMoment.prices 5094 Bundle0636.v6 :=
  witness% EdenMoment.prices 5094 Zone636.valid6 Bundle0636.v6
private theorem check5094 : test 5094 Bundle0636.v6 (EdenMoment.prices 5094) pk5094.result = true := by decide +kernel
theorem ok5094 : Done EdenMoment.prices 5094 := ⟨Bundle0636.v6,pk5094,check5094⟩

private noncomputable def pk5095 : Packet EdenMoment.prices 5095 Bundle0636.v7 :=
  witness% EdenMoment.prices 5095 Zone636.valid7 Bundle0636.v7
private theorem check5095 : test 5095 Bundle0636.v7 (EdenMoment.prices 5095) pk5095.result = true := by decide +kernel
theorem ok5095 : Done EdenMoment.prices 5095 := ⟨Bundle0636.v7,pk5095,check5095⟩
theorem ready : Complete prices 5092 5096 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5092) (EdenMoment.single ok5093)) (EdenMoment.merge (EdenMoment.single ok5094) (EdenMoment.single ok5095)))
end TiltSeg1273
#print axioms TiltSeg1273.ready
