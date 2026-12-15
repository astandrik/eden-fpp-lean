import TiltDB
import TiltImport
import Zone0662
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1325

private noncomputable def pk5300 : Packet EdenMoment.prices 5300 Bundle0662.v4 :=
  witness% EdenMoment.prices 5300 Zone662.valid4 Bundle0662.v4
private theorem check5300 : test 5300 Bundle0662.v4 (EdenMoment.prices 5300) pk5300.result = true := by decide +kernel
theorem ok5300 : Done EdenMoment.prices 5300 := ⟨Bundle0662.v4,pk5300,check5300⟩

private noncomputable def pk5301 : Packet EdenMoment.prices 5301 Bundle0662.v5 :=
  witness% EdenMoment.prices 5301 Zone662.valid5 Bundle0662.v5
private theorem check5301 : test 5301 Bundle0662.v5 (EdenMoment.prices 5301) pk5301.result = true := by decide +kernel
theorem ok5301 : Done EdenMoment.prices 5301 := ⟨Bundle0662.v5,pk5301,check5301⟩

private noncomputable def pk5302 : Packet EdenMoment.prices 5302 Bundle0662.v6 :=
  witness% EdenMoment.prices 5302 Zone662.valid6 Bundle0662.v6
private theorem check5302 : test 5302 Bundle0662.v6 (EdenMoment.prices 5302) pk5302.result = true := by decide +kernel
theorem ok5302 : Done EdenMoment.prices 5302 := ⟨Bundle0662.v6,pk5302,check5302⟩

private noncomputable def pk5303 : Packet EdenMoment.prices 5303 Bundle0662.v7 :=
  witness% EdenMoment.prices 5303 Zone662.valid7 Bundle0662.v7
private theorem check5303 : test 5303 Bundle0662.v7 (EdenMoment.prices 5303) pk5303.result = true := by decide +kernel
theorem ok5303 : Done EdenMoment.prices 5303 := ⟨Bundle0662.v7,pk5303,check5303⟩
theorem ready : Complete prices 5300 5304 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5300) (EdenMoment.single ok5301)) (EdenMoment.merge (EdenMoment.single ok5302) (EdenMoment.single ok5303)))
end TiltSeg1325
#print axioms TiltSeg1325.ready
