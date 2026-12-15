import TiltDB
import TiltImport
import Zone0778
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1557

private noncomputable def pk6228 : Packet EdenMoment.prices 6228 Bundle0778.v4 :=
  witness% EdenMoment.prices 6228 Zone778.valid4 Bundle0778.v4
private theorem check6228 : test 6228 Bundle0778.v4 (EdenMoment.prices 6228) pk6228.result = true := by decide +kernel
theorem ok6228 : Done EdenMoment.prices 6228 := ⟨Bundle0778.v4,pk6228,check6228⟩

private noncomputable def pk6229 : Packet EdenMoment.prices 6229 Bundle0778.v5 :=
  witness% EdenMoment.prices 6229 Zone778.valid5 Bundle0778.v5
private theorem check6229 : test 6229 Bundle0778.v5 (EdenMoment.prices 6229) pk6229.result = true := by decide +kernel
theorem ok6229 : Done EdenMoment.prices 6229 := ⟨Bundle0778.v5,pk6229,check6229⟩

private noncomputable def pk6230 : Packet EdenMoment.prices 6230 Bundle0778.v6 :=
  witness% EdenMoment.prices 6230 Zone778.valid6 Bundle0778.v6
private theorem check6230 : test 6230 Bundle0778.v6 (EdenMoment.prices 6230) pk6230.result = true := by decide +kernel
theorem ok6230 : Done EdenMoment.prices 6230 := ⟨Bundle0778.v6,pk6230,check6230⟩

private noncomputable def pk6231 : Packet EdenMoment.prices 6231 Bundle0778.v7 :=
  witness% EdenMoment.prices 6231 Zone778.valid7 Bundle0778.v7
private theorem check6231 : test 6231 Bundle0778.v7 (EdenMoment.prices 6231) pk6231.result = true := by decide +kernel
theorem ok6231 : Done EdenMoment.prices 6231 := ⟨Bundle0778.v7,pk6231,check6231⟩
theorem ready : Complete prices 6228 6232 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6228) (EdenMoment.single ok6229)) (EdenMoment.merge (EdenMoment.single ok6230) (EdenMoment.single ok6231)))
end TiltSeg1557
#print axioms TiltSeg1557.ready
