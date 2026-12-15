import TiltDB
import TiltImport
import Zone0531
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1062

private noncomputable def pk4248 : Packet EdenMoment.prices 4248 Bundle0531.v0 :=
  witness% EdenMoment.prices 4248 Zone531.valid0 Bundle0531.v0
private theorem check4248 : test 4248 Bundle0531.v0 (EdenMoment.prices 4248) pk4248.result = true := by decide +kernel
theorem ok4248 : Done EdenMoment.prices 4248 := ⟨Bundle0531.v0,pk4248,check4248⟩

private noncomputable def pk4249 : Packet EdenMoment.prices 4249 Bundle0531.v1 :=
  witness% EdenMoment.prices 4249 Zone531.valid1 Bundle0531.v1
private theorem check4249 : test 4249 Bundle0531.v1 (EdenMoment.prices 4249) pk4249.result = true := by decide +kernel
theorem ok4249 : Done EdenMoment.prices 4249 := ⟨Bundle0531.v1,pk4249,check4249⟩

private noncomputable def pk4250 : Packet EdenMoment.prices 4250 Bundle0531.v2 :=
  witness% EdenMoment.prices 4250 Zone531.valid2 Bundle0531.v2
private theorem check4250 : test 4250 Bundle0531.v2 (EdenMoment.prices 4250) pk4250.result = true := by decide +kernel
theorem ok4250 : Done EdenMoment.prices 4250 := ⟨Bundle0531.v2,pk4250,check4250⟩

private noncomputable def pk4251 : Packet EdenMoment.prices 4251 Bundle0531.v3 :=
  witness% EdenMoment.prices 4251 Zone531.valid3 Bundle0531.v3
private theorem check4251 : test 4251 Bundle0531.v3 (EdenMoment.prices 4251) pk4251.result = true := by decide +kernel
theorem ok4251 : Done EdenMoment.prices 4251 := ⟨Bundle0531.v3,pk4251,check4251⟩
theorem ready : Complete prices 4248 4252 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4248) (EdenMoment.single ok4249)) (EdenMoment.merge (EdenMoment.single ok4250) (EdenMoment.single ok4251)))
end TiltSeg1062
#print axioms TiltSeg1062.ready
