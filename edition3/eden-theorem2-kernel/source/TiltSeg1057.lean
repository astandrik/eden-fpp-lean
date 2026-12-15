import TiltDB
import TiltImport
import Zone0528
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1057

private noncomputable def pk4228 : Packet EdenMoment.prices 4228 Bundle0528.v4 :=
  witness% EdenMoment.prices 4228 Zone528.valid4 Bundle0528.v4
private theorem check4228 : test 4228 Bundle0528.v4 (EdenMoment.prices 4228) pk4228.result = true := by decide +kernel
theorem ok4228 : Done EdenMoment.prices 4228 := ⟨Bundle0528.v4,pk4228,check4228⟩

private noncomputable def pk4229 : Packet EdenMoment.prices 4229 Bundle0528.v5 :=
  witness% EdenMoment.prices 4229 Zone528.valid5 Bundle0528.v5
private theorem check4229 : test 4229 Bundle0528.v5 (EdenMoment.prices 4229) pk4229.result = true := by decide +kernel
theorem ok4229 : Done EdenMoment.prices 4229 := ⟨Bundle0528.v5,pk4229,check4229⟩

private noncomputable def pk4230 : Packet EdenMoment.prices 4230 Bundle0528.v6 :=
  witness% EdenMoment.prices 4230 Zone528.valid6 Bundle0528.v6
private theorem check4230 : test 4230 Bundle0528.v6 (EdenMoment.prices 4230) pk4230.result = true := by decide +kernel
theorem ok4230 : Done EdenMoment.prices 4230 := ⟨Bundle0528.v6,pk4230,check4230⟩

private noncomputable def pk4231 : Packet EdenMoment.prices 4231 Bundle0528.v7 :=
  witness% EdenMoment.prices 4231 Zone528.valid7 Bundle0528.v7
private theorem check4231 : test 4231 Bundle0528.v7 (EdenMoment.prices 4231) pk4231.result = true := by decide +kernel
theorem ok4231 : Done EdenMoment.prices 4231 := ⟨Bundle0528.v7,pk4231,check4231⟩
theorem ready : Complete prices 4228 4232 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4228) (EdenMoment.single ok4229)) (EdenMoment.merge (EdenMoment.single ok4230) (EdenMoment.single ok4231)))
end TiltSeg1057
#print axioms TiltSeg1057.ready
