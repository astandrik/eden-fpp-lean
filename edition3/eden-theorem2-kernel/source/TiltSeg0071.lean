import TiltDB
import TiltImport
import Zone0035
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0071

private noncomputable def pk284 : Packet EdenMoment.prices 284 Bundle0035.v4 :=
  witness% EdenMoment.prices 284 Zone35.valid4 Bundle0035.v4
private theorem check284 : test 284 Bundle0035.v4 (EdenMoment.prices 284) pk284.result = true := by decide +kernel
theorem ok284 : Done EdenMoment.prices 284 := ⟨Bundle0035.v4,pk284,check284⟩

private noncomputable def pk285 : Packet EdenMoment.prices 285 Bundle0035.v5 :=
  witness% EdenMoment.prices 285 Zone35.valid5 Bundle0035.v5
private theorem check285 : test 285 Bundle0035.v5 (EdenMoment.prices 285) pk285.result = true := by decide +kernel
theorem ok285 : Done EdenMoment.prices 285 := ⟨Bundle0035.v5,pk285,check285⟩

private noncomputable def pk286 : Packet EdenMoment.prices 286 Bundle0035.v6 :=
  witness% EdenMoment.prices 286 Zone35.valid6 Bundle0035.v6
private theorem check286 : test 286 Bundle0035.v6 (EdenMoment.prices 286) pk286.result = true := by decide +kernel
theorem ok286 : Done EdenMoment.prices 286 := ⟨Bundle0035.v6,pk286,check286⟩

private noncomputable def pk287 : Packet EdenMoment.prices 287 Bundle0035.v7 :=
  witness% EdenMoment.prices 287 Zone35.valid7 Bundle0035.v7
private theorem check287 : test 287 Bundle0035.v7 (EdenMoment.prices 287) pk287.result = true := by decide +kernel
theorem ok287 : Done EdenMoment.prices 287 := ⟨Bundle0035.v7,pk287,check287⟩
theorem ready : Complete prices 284 288 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok284) (EdenMoment.single ok285)) (EdenMoment.merge (EdenMoment.single ok286) (EdenMoment.single ok287)))
end TiltSeg0071
#print axioms TiltSeg0071.ready
