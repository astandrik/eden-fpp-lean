import TiltDB
import TiltImport
import Zone0533
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1067

private noncomputable def pk4268 : Packet EdenMoment.prices 4268 Bundle0533.v4 :=
  witness% EdenMoment.prices 4268 Zone533.valid4 Bundle0533.v4
private theorem check4268 : test 4268 Bundle0533.v4 (EdenMoment.prices 4268) pk4268.result = true := by decide +kernel
theorem ok4268 : Done EdenMoment.prices 4268 := ⟨Bundle0533.v4,pk4268,check4268⟩

private noncomputable def pk4269 : Packet EdenMoment.prices 4269 Bundle0533.v5 :=
  witness% EdenMoment.prices 4269 Zone533.valid5 Bundle0533.v5
private theorem check4269 : test 4269 Bundle0533.v5 (EdenMoment.prices 4269) pk4269.result = true := by decide +kernel
theorem ok4269 : Done EdenMoment.prices 4269 := ⟨Bundle0533.v5,pk4269,check4269⟩

private noncomputable def pk4270 : Packet EdenMoment.prices 4270 Bundle0533.v6 :=
  witness% EdenMoment.prices 4270 Zone533.valid6 Bundle0533.v6
private theorem check4270 : test 4270 Bundle0533.v6 (EdenMoment.prices 4270) pk4270.result = true := by decide +kernel
theorem ok4270 : Done EdenMoment.prices 4270 := ⟨Bundle0533.v6,pk4270,check4270⟩

private noncomputable def pk4271 : Packet EdenMoment.prices 4271 Bundle0533.v7 :=
  witness% EdenMoment.prices 4271 Zone533.valid7 Bundle0533.v7
private theorem check4271 : test 4271 Bundle0533.v7 (EdenMoment.prices 4271) pk4271.result = true := by decide +kernel
theorem ok4271 : Done EdenMoment.prices 4271 := ⟨Bundle0533.v7,pk4271,check4271⟩
theorem ready : Complete prices 4268 4272 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4268) (EdenMoment.single ok4269)) (EdenMoment.merge (EdenMoment.single ok4270) (EdenMoment.single ok4271)))
end TiltSeg1067
#print axioms TiltSeg1067.ready
