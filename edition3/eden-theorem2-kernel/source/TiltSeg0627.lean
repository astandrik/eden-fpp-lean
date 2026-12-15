import TiltDB
import TiltImport
import Zone0313
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0627

private noncomputable def pk2508 : Packet EdenMoment.prices 2508 Bundle0313.v4 :=
  witness% EdenMoment.prices 2508 Zone313.valid4 Bundle0313.v4
private theorem check2508 : test 2508 Bundle0313.v4 (EdenMoment.prices 2508) pk2508.result = true := by decide +kernel
theorem ok2508 : Done EdenMoment.prices 2508 := ⟨Bundle0313.v4,pk2508,check2508⟩

private noncomputable def pk2509 : Packet EdenMoment.prices 2509 Bundle0313.v5 :=
  witness% EdenMoment.prices 2509 Zone313.valid5 Bundle0313.v5
private theorem check2509 : test 2509 Bundle0313.v5 (EdenMoment.prices 2509) pk2509.result = true := by decide +kernel
theorem ok2509 : Done EdenMoment.prices 2509 := ⟨Bundle0313.v5,pk2509,check2509⟩

private noncomputable def pk2510 : Packet EdenMoment.prices 2510 Bundle0313.v6 :=
  witness% EdenMoment.prices 2510 Zone313.valid6 Bundle0313.v6
private theorem check2510 : test 2510 Bundle0313.v6 (EdenMoment.prices 2510) pk2510.result = true := by decide +kernel
theorem ok2510 : Done EdenMoment.prices 2510 := ⟨Bundle0313.v6,pk2510,check2510⟩

private noncomputable def pk2511 : Packet EdenMoment.prices 2511 Bundle0313.v7 :=
  witness% EdenMoment.prices 2511 Zone313.valid7 Bundle0313.v7
private theorem check2511 : test 2511 Bundle0313.v7 (EdenMoment.prices 2511) pk2511.result = true := by decide +kernel
theorem ok2511 : Done EdenMoment.prices 2511 := ⟨Bundle0313.v7,pk2511,check2511⟩
theorem ready : Complete prices 2508 2512 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2508) (EdenMoment.single ok2509)) (EdenMoment.merge (EdenMoment.single ok2510) (EdenMoment.single ok2511)))
end TiltSeg0627
#print axioms TiltSeg0627.ready
