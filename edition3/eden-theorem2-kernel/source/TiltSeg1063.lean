import TiltDB
import TiltImport
import Zone0531
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1063

private noncomputable def pk4252 : Packet EdenMoment.prices 4252 Bundle0531.v4 :=
  witness% EdenMoment.prices 4252 Zone531.valid4 Bundle0531.v4
private theorem check4252 : test 4252 Bundle0531.v4 (EdenMoment.prices 4252) pk4252.result = true := by decide +kernel
theorem ok4252 : Done EdenMoment.prices 4252 := ⟨Bundle0531.v4,pk4252,check4252⟩

private noncomputable def pk4253 : Packet EdenMoment.prices 4253 Bundle0531.v5 :=
  witness% EdenMoment.prices 4253 Zone531.valid5 Bundle0531.v5
private theorem check4253 : test 4253 Bundle0531.v5 (EdenMoment.prices 4253) pk4253.result = true := by decide +kernel
theorem ok4253 : Done EdenMoment.prices 4253 := ⟨Bundle0531.v5,pk4253,check4253⟩

private noncomputable def pk4254 : Packet EdenMoment.prices 4254 Bundle0531.v6 :=
  witness% EdenMoment.prices 4254 Zone531.valid6 Bundle0531.v6
private theorem check4254 : test 4254 Bundle0531.v6 (EdenMoment.prices 4254) pk4254.result = true := by decide +kernel
theorem ok4254 : Done EdenMoment.prices 4254 := ⟨Bundle0531.v6,pk4254,check4254⟩

private noncomputable def pk4255 : Packet EdenMoment.prices 4255 Bundle0531.v7 :=
  witness% EdenMoment.prices 4255 Zone531.valid7 Bundle0531.v7
private theorem check4255 : test 4255 Bundle0531.v7 (EdenMoment.prices 4255) pk4255.result = true := by decide +kernel
theorem ok4255 : Done EdenMoment.prices 4255 := ⟨Bundle0531.v7,pk4255,check4255⟩
theorem ready : Complete prices 4252 4256 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4252) (EdenMoment.single ok4253)) (EdenMoment.merge (EdenMoment.single ok4254) (EdenMoment.single ok4255)))
end TiltSeg1063
#print axioms TiltSeg1063.ready
