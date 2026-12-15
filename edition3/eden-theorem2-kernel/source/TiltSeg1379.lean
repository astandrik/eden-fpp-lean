import TiltDB
import TiltImport
import Zone0689
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1379

private noncomputable def pk5516 : Packet EdenMoment.prices 5516 Bundle0689.v4 :=
  witness% EdenMoment.prices 5516 Zone689.valid4 Bundle0689.v4
private theorem check5516 : test 5516 Bundle0689.v4 (EdenMoment.prices 5516) pk5516.result = true := by decide +kernel
theorem ok5516 : Done EdenMoment.prices 5516 := ⟨Bundle0689.v4,pk5516,check5516⟩

private noncomputable def pk5517 : Packet EdenMoment.prices 5517 Bundle0689.v5 :=
  witness% EdenMoment.prices 5517 Zone689.valid5 Bundle0689.v5
private theorem check5517 : test 5517 Bundle0689.v5 (EdenMoment.prices 5517) pk5517.result = true := by decide +kernel
theorem ok5517 : Done EdenMoment.prices 5517 := ⟨Bundle0689.v5,pk5517,check5517⟩

private noncomputable def pk5518 : Packet EdenMoment.prices 5518 Bundle0689.v6 :=
  witness% EdenMoment.prices 5518 Zone689.valid6 Bundle0689.v6
private theorem check5518 : test 5518 Bundle0689.v6 (EdenMoment.prices 5518) pk5518.result = true := by decide +kernel
theorem ok5518 : Done EdenMoment.prices 5518 := ⟨Bundle0689.v6,pk5518,check5518⟩

private noncomputable def pk5519 : Packet EdenMoment.prices 5519 Bundle0689.v7 :=
  witness% EdenMoment.prices 5519 Zone689.valid7 Bundle0689.v7
private theorem check5519 : test 5519 Bundle0689.v7 (EdenMoment.prices 5519) pk5519.result = true := by decide +kernel
theorem ok5519 : Done EdenMoment.prices 5519 := ⟨Bundle0689.v7,pk5519,check5519⟩
theorem ready : Complete prices 5516 5520 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5516) (EdenMoment.single ok5517)) (EdenMoment.merge (EdenMoment.single ok5518) (EdenMoment.single ok5519)))
end TiltSeg1379
#print axioms TiltSeg1379.ready
