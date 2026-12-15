import TiltDB
import TiltImport
import Zone0786
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1573

private noncomputable def pk6292 : Packet EdenMoment.prices 6292 Bundle0786.v4 :=
  witness% EdenMoment.prices 6292 Zone786.valid4 Bundle0786.v4
private theorem check6292 : test 6292 Bundle0786.v4 (EdenMoment.prices 6292) pk6292.result = true := by decide +kernel
theorem ok6292 : Done EdenMoment.prices 6292 := ⟨Bundle0786.v4,pk6292,check6292⟩

private noncomputable def pk6293 : Packet EdenMoment.prices 6293 Bundle0786.v5 :=
  witness% EdenMoment.prices 6293 Zone786.valid5 Bundle0786.v5
private theorem check6293 : test 6293 Bundle0786.v5 (EdenMoment.prices 6293) pk6293.result = true := by decide +kernel
theorem ok6293 : Done EdenMoment.prices 6293 := ⟨Bundle0786.v5,pk6293,check6293⟩

private noncomputable def pk6294 : Packet EdenMoment.prices 6294 Bundle0786.v6 :=
  witness% EdenMoment.prices 6294 Zone786.valid6 Bundle0786.v6
private theorem check6294 : test 6294 Bundle0786.v6 (EdenMoment.prices 6294) pk6294.result = true := by decide +kernel
theorem ok6294 : Done EdenMoment.prices 6294 := ⟨Bundle0786.v6,pk6294,check6294⟩

private noncomputable def pk6295 : Packet EdenMoment.prices 6295 Bundle0786.v7 :=
  witness% EdenMoment.prices 6295 Zone786.valid7 Bundle0786.v7
private theorem check6295 : test 6295 Bundle0786.v7 (EdenMoment.prices 6295) pk6295.result = true := by decide +kernel
theorem ok6295 : Done EdenMoment.prices 6295 := ⟨Bundle0786.v7,pk6295,check6295⟩
theorem ready : Complete prices 6292 6296 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6292) (EdenMoment.single ok6293)) (EdenMoment.merge (EdenMoment.single ok6294) (EdenMoment.single ok6295)))
end TiltSeg1573
#print axioms TiltSeg1573.ready
