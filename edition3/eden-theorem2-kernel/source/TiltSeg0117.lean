import TiltDB
import TiltImport
import Zone0058
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0117

private noncomputable def pk468 : Packet EdenMoment.prices 468 Bundle0058.v4 :=
  witness% EdenMoment.prices 468 Zone58.valid4 Bundle0058.v4
private theorem check468 : test 468 Bundle0058.v4 (EdenMoment.prices 468) pk468.result = true := by decide +kernel
theorem ok468 : Done EdenMoment.prices 468 := ⟨Bundle0058.v4,pk468,check468⟩

private noncomputable def pk469 : Packet EdenMoment.prices 469 Bundle0058.v5 :=
  witness% EdenMoment.prices 469 Zone58.valid5 Bundle0058.v5
private theorem check469 : test 469 Bundle0058.v5 (EdenMoment.prices 469) pk469.result = true := by decide +kernel
theorem ok469 : Done EdenMoment.prices 469 := ⟨Bundle0058.v5,pk469,check469⟩

private noncomputable def pk470 : Packet EdenMoment.prices 470 Bundle0058.v6 :=
  witness% EdenMoment.prices 470 Zone58.valid6 Bundle0058.v6
private theorem check470 : test 470 Bundle0058.v6 (EdenMoment.prices 470) pk470.result = true := by decide +kernel
theorem ok470 : Done EdenMoment.prices 470 := ⟨Bundle0058.v6,pk470,check470⟩

private noncomputable def pk471 : Packet EdenMoment.prices 471 Bundle0058.v7 :=
  witness% EdenMoment.prices 471 Zone58.valid7 Bundle0058.v7
private theorem check471 : test 471 Bundle0058.v7 (EdenMoment.prices 471) pk471.result = true := by decide +kernel
theorem ok471 : Done EdenMoment.prices 471 := ⟨Bundle0058.v7,pk471,check471⟩
theorem ready : Complete prices 468 472 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok468) (EdenMoment.single ok469)) (EdenMoment.merge (EdenMoment.single ok470) (EdenMoment.single ok471)))
end TiltSeg0117
#print axioms TiltSeg0117.ready
