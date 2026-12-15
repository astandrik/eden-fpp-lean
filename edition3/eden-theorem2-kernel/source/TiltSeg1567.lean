import TiltDB
import TiltImport
import Zone0783
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1567

private noncomputable def pk6268 : Packet EdenMoment.prices 6268 Bundle0783.v4 :=
  witness% EdenMoment.prices 6268 Zone783.valid4 Bundle0783.v4
private theorem check6268 : test 6268 Bundle0783.v4 (EdenMoment.prices 6268) pk6268.result = true := by decide +kernel
theorem ok6268 : Done EdenMoment.prices 6268 := ⟨Bundle0783.v4,pk6268,check6268⟩

private noncomputable def pk6269 : Packet EdenMoment.prices 6269 Bundle0783.v5 :=
  witness% EdenMoment.prices 6269 Zone783.valid5 Bundle0783.v5
private theorem check6269 : test 6269 Bundle0783.v5 (EdenMoment.prices 6269) pk6269.result = true := by decide +kernel
theorem ok6269 : Done EdenMoment.prices 6269 := ⟨Bundle0783.v5,pk6269,check6269⟩

private noncomputable def pk6270 : Packet EdenMoment.prices 6270 Bundle0783.v6 :=
  witness% EdenMoment.prices 6270 Zone783.valid6 Bundle0783.v6
private theorem check6270 : test 6270 Bundle0783.v6 (EdenMoment.prices 6270) pk6270.result = true := by decide +kernel
theorem ok6270 : Done EdenMoment.prices 6270 := ⟨Bundle0783.v6,pk6270,check6270⟩

private noncomputable def pk6271 : Packet EdenMoment.prices 6271 Bundle0783.v7 :=
  witness% EdenMoment.prices 6271 Zone783.valid7 Bundle0783.v7
private theorem check6271 : test 6271 Bundle0783.v7 (EdenMoment.prices 6271) pk6271.result = true := by decide +kernel
theorem ok6271 : Done EdenMoment.prices 6271 := ⟨Bundle0783.v7,pk6271,check6271⟩
theorem ready : Complete prices 6268 6272 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6268) (EdenMoment.single ok6269)) (EdenMoment.merge (EdenMoment.single ok6270) (EdenMoment.single ok6271)))
end TiltSeg1567
#print axioms TiltSeg1567.ready
