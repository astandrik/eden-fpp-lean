import TiltDB
import TiltImport
import Zone0033
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0067

private noncomputable def pk268 : Packet EdenMoment.prices 268 Bundle0033.v4 :=
  witness% EdenMoment.prices 268 Zone33.valid4 Bundle0033.v4
private theorem check268 : test 268 Bundle0033.v4 (EdenMoment.prices 268) pk268.result = true := by decide +kernel
theorem ok268 : Done EdenMoment.prices 268 := ⟨Bundle0033.v4,pk268,check268⟩

private noncomputable def pk269 : Packet EdenMoment.prices 269 Bundle0033.v5 :=
  witness% EdenMoment.prices 269 Zone33.valid5 Bundle0033.v5
private theorem check269 : test 269 Bundle0033.v5 (EdenMoment.prices 269) pk269.result = true := by decide +kernel
theorem ok269 : Done EdenMoment.prices 269 := ⟨Bundle0033.v5,pk269,check269⟩

private noncomputable def pk270 : Packet EdenMoment.prices 270 Bundle0033.v6 :=
  witness% EdenMoment.prices 270 Zone33.valid6 Bundle0033.v6
private theorem check270 : test 270 Bundle0033.v6 (EdenMoment.prices 270) pk270.result = true := by decide +kernel
theorem ok270 : Done EdenMoment.prices 270 := ⟨Bundle0033.v6,pk270,check270⟩

private noncomputable def pk271 : Packet EdenMoment.prices 271 Bundle0033.v7 :=
  witness% EdenMoment.prices 271 Zone33.valid7 Bundle0033.v7
private theorem check271 : test 271 Bundle0033.v7 (EdenMoment.prices 271) pk271.result = true := by decide +kernel
theorem ok271 : Done EdenMoment.prices 271 := ⟨Bundle0033.v7,pk271,check271⟩
theorem ready : Complete prices 268 272 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok268) (EdenMoment.single ok269)) (EdenMoment.merge (EdenMoment.single ok270) (EdenMoment.single ok271)))
end TiltSeg0067
#print axioms TiltSeg0067.ready
