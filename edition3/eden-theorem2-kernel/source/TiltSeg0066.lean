import TiltDB
import TiltImport
import Zone0033
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0066

private noncomputable def pk264 : Packet EdenMoment.prices 264 Bundle0033.v0 :=
  witness% EdenMoment.prices 264 Zone33.valid0 Bundle0033.v0
private theorem check264 : test 264 Bundle0033.v0 (EdenMoment.prices 264) pk264.result = true := by decide +kernel
theorem ok264 : Done EdenMoment.prices 264 := ⟨Bundle0033.v0,pk264,check264⟩

private noncomputable def pk265 : Packet EdenMoment.prices 265 Bundle0033.v1 :=
  witness% EdenMoment.prices 265 Zone33.valid1 Bundle0033.v1
private theorem check265 : test 265 Bundle0033.v1 (EdenMoment.prices 265) pk265.result = true := by decide +kernel
theorem ok265 : Done EdenMoment.prices 265 := ⟨Bundle0033.v1,pk265,check265⟩

private noncomputable def pk266 : Packet EdenMoment.prices 266 Bundle0033.v2 :=
  witness% EdenMoment.prices 266 Zone33.valid2 Bundle0033.v2
private theorem check266 : test 266 Bundle0033.v2 (EdenMoment.prices 266) pk266.result = true := by decide +kernel
theorem ok266 : Done EdenMoment.prices 266 := ⟨Bundle0033.v2,pk266,check266⟩

private noncomputable def pk267 : Packet EdenMoment.prices 267 Bundle0033.v3 :=
  witness% EdenMoment.prices 267 Zone33.valid3 Bundle0033.v3
private theorem check267 : test 267 Bundle0033.v3 (EdenMoment.prices 267) pk267.result = true := by decide +kernel
theorem ok267 : Done EdenMoment.prices 267 := ⟨Bundle0033.v3,pk267,check267⟩
theorem ready : Complete prices 264 268 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok264) (EdenMoment.single ok265)) (EdenMoment.merge (EdenMoment.single ok266) (EdenMoment.single ok267)))
end TiltSeg0066
#print axioms TiltSeg0066.ready
