import TiltDB
import TiltImport
import Zone0538
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1076

private noncomputable def pk4304 : Packet EdenMoment.prices 4304 Bundle0538.v0 :=
  witness% EdenMoment.prices 4304 Zone538.valid0 Bundle0538.v0
private theorem check4304 : test 4304 Bundle0538.v0 (EdenMoment.prices 4304) pk4304.result = true := by decide +kernel
theorem ok4304 : Done EdenMoment.prices 4304 := ⟨Bundle0538.v0,pk4304,check4304⟩

private noncomputable def pk4305 : Packet EdenMoment.prices 4305 Bundle0538.v1 :=
  witness% EdenMoment.prices 4305 Zone538.valid1 Bundle0538.v1
private theorem check4305 : test 4305 Bundle0538.v1 (EdenMoment.prices 4305) pk4305.result = true := by decide +kernel
theorem ok4305 : Done EdenMoment.prices 4305 := ⟨Bundle0538.v1,pk4305,check4305⟩

private noncomputable def pk4306 : Packet EdenMoment.prices 4306 Bundle0538.v2 :=
  witness% EdenMoment.prices 4306 Zone538.valid2 Bundle0538.v2
private theorem check4306 : test 4306 Bundle0538.v2 (EdenMoment.prices 4306) pk4306.result = true := by decide +kernel
theorem ok4306 : Done EdenMoment.prices 4306 := ⟨Bundle0538.v2,pk4306,check4306⟩

private noncomputable def pk4307 : Packet EdenMoment.prices 4307 Bundle0538.v3 :=
  witness% EdenMoment.prices 4307 Zone538.valid3 Bundle0538.v3
private theorem check4307 : test 4307 Bundle0538.v3 (EdenMoment.prices 4307) pk4307.result = true := by decide +kernel
theorem ok4307 : Done EdenMoment.prices 4307 := ⟨Bundle0538.v3,pk4307,check4307⟩
theorem ready : Complete prices 4304 4308 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4304) (EdenMoment.single ok4305)) (EdenMoment.merge (EdenMoment.single ok4306) (EdenMoment.single ok4307)))
end TiltSeg1076
#print axioms TiltSeg1076.ready
