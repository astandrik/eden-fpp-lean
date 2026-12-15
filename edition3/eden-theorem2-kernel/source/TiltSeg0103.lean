import TiltDB
import TiltImport
import Zone0051
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0103

private noncomputable def pk412 : Packet EdenMoment.prices 412 Bundle0051.v4 :=
  witness% EdenMoment.prices 412 Zone51.valid4 Bundle0051.v4
private theorem check412 : test 412 Bundle0051.v4 (EdenMoment.prices 412) pk412.result = true := by decide +kernel
theorem ok412 : Done EdenMoment.prices 412 := ⟨Bundle0051.v4,pk412,check412⟩

private noncomputable def pk413 : Packet EdenMoment.prices 413 Bundle0051.v5 :=
  witness% EdenMoment.prices 413 Zone51.valid5 Bundle0051.v5
private theorem check413 : test 413 Bundle0051.v5 (EdenMoment.prices 413) pk413.result = true := by decide +kernel
theorem ok413 : Done EdenMoment.prices 413 := ⟨Bundle0051.v5,pk413,check413⟩

private noncomputable def pk414 : Packet EdenMoment.prices 414 Bundle0051.v6 :=
  witness% EdenMoment.prices 414 Zone51.valid6 Bundle0051.v6
private theorem check414 : test 414 Bundle0051.v6 (EdenMoment.prices 414) pk414.result = true := by decide +kernel
theorem ok414 : Done EdenMoment.prices 414 := ⟨Bundle0051.v6,pk414,check414⟩

private noncomputable def pk415 : Packet EdenMoment.prices 415 Bundle0051.v7 :=
  witness% EdenMoment.prices 415 Zone51.valid7 Bundle0051.v7
private theorem check415 : test 415 Bundle0051.v7 (EdenMoment.prices 415) pk415.result = true := by decide +kernel
theorem ok415 : Done EdenMoment.prices 415 := ⟨Bundle0051.v7,pk415,check415⟩
theorem ready : Complete prices 412 416 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok412) (EdenMoment.single ok413)) (EdenMoment.merge (EdenMoment.single ok414) (EdenMoment.single ok415)))
end TiltSeg0103
#print axioms TiltSeg0103.ready
