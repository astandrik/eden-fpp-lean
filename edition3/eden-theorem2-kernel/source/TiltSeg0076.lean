import TiltDB
import TiltImport
import Zone0038
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0076

private noncomputable def pk304 : Packet EdenMoment.prices 304 Bundle0038.v0 :=
  witness% EdenMoment.prices 304 Zone38.valid0 Bundle0038.v0
private theorem check304 : test 304 Bundle0038.v0 (EdenMoment.prices 304) pk304.result = true := by decide +kernel
theorem ok304 : Done EdenMoment.prices 304 := ⟨Bundle0038.v0,pk304,check304⟩

private noncomputable def pk305 : Packet EdenMoment.prices 305 Bundle0038.v1 :=
  witness% EdenMoment.prices 305 Zone38.valid1 Bundle0038.v1
private theorem check305 : test 305 Bundle0038.v1 (EdenMoment.prices 305) pk305.result = true := by decide +kernel
theorem ok305 : Done EdenMoment.prices 305 := ⟨Bundle0038.v1,pk305,check305⟩

private noncomputable def pk306 : Packet EdenMoment.prices 306 Bundle0038.v2 :=
  witness% EdenMoment.prices 306 Zone38.valid2 Bundle0038.v2
private theorem check306 : test 306 Bundle0038.v2 (EdenMoment.prices 306) pk306.result = true := by decide +kernel
theorem ok306 : Done EdenMoment.prices 306 := ⟨Bundle0038.v2,pk306,check306⟩

private noncomputable def pk307 : Packet EdenMoment.prices 307 Bundle0038.v3 :=
  witness% EdenMoment.prices 307 Zone38.valid3 Bundle0038.v3
private theorem check307 : test 307 Bundle0038.v3 (EdenMoment.prices 307) pk307.result = true := by decide +kernel
theorem ok307 : Done EdenMoment.prices 307 := ⟨Bundle0038.v3,pk307,check307⟩
theorem ready : Complete prices 304 308 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok304) (EdenMoment.single ok305)) (EdenMoment.merge (EdenMoment.single ok306) (EdenMoment.single ok307)))
end TiltSeg0076
#print axioms TiltSeg0076.ready
