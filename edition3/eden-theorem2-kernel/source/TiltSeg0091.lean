import TiltDB
import TiltImport
import Zone0045
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0091

private noncomputable def pk364 : Packet EdenMoment.prices 364 Bundle0045.v4 :=
  witness% EdenMoment.prices 364 Zone45.valid4 Bundle0045.v4
private theorem check364 : test 364 Bundle0045.v4 (EdenMoment.prices 364) pk364.result = true := by decide +kernel
theorem ok364 : Done EdenMoment.prices 364 := ⟨Bundle0045.v4,pk364,check364⟩

private noncomputable def pk365 : Packet EdenMoment.prices 365 Bundle0045.v5 :=
  witness% EdenMoment.prices 365 Zone45.valid5 Bundle0045.v5
private theorem check365 : test 365 Bundle0045.v5 (EdenMoment.prices 365) pk365.result = true := by decide +kernel
theorem ok365 : Done EdenMoment.prices 365 := ⟨Bundle0045.v5,pk365,check365⟩

private noncomputable def pk366 : Packet EdenMoment.prices 366 Bundle0045.v6 :=
  witness% EdenMoment.prices 366 Zone45.valid6 Bundle0045.v6
private theorem check366 : test 366 Bundle0045.v6 (EdenMoment.prices 366) pk366.result = true := by decide +kernel
theorem ok366 : Done EdenMoment.prices 366 := ⟨Bundle0045.v6,pk366,check366⟩

private noncomputable def pk367 : Packet EdenMoment.prices 367 Bundle0045.v7 :=
  witness% EdenMoment.prices 367 Zone45.valid7 Bundle0045.v7
private theorem check367 : test 367 Bundle0045.v7 (EdenMoment.prices 367) pk367.result = true := by decide +kernel
theorem ok367 : Done EdenMoment.prices 367 := ⟨Bundle0045.v7,pk367,check367⟩
theorem ready : Complete prices 364 368 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok364) (EdenMoment.single ok365)) (EdenMoment.merge (EdenMoment.single ok366) (EdenMoment.single ok367)))
end TiltSeg0091
#print axioms TiltSeg0091.ready
