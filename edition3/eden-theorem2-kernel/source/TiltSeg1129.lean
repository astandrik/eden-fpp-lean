import TiltDB
import TiltImport
import Zone0564
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1129

private noncomputable def pk4516 : Packet EdenMoment.prices 4516 Bundle0564.v4 :=
  witness% EdenMoment.prices 4516 Zone564.valid4 Bundle0564.v4
private theorem check4516 : test 4516 Bundle0564.v4 (EdenMoment.prices 4516) pk4516.result = true := by decide +kernel
theorem ok4516 : Done EdenMoment.prices 4516 := ⟨Bundle0564.v4,pk4516,check4516⟩

private noncomputable def pk4517 : Packet EdenMoment.prices 4517 Bundle0564.v5 :=
  witness% EdenMoment.prices 4517 Zone564.valid5 Bundle0564.v5
private theorem check4517 : test 4517 Bundle0564.v5 (EdenMoment.prices 4517) pk4517.result = true := by decide +kernel
theorem ok4517 : Done EdenMoment.prices 4517 := ⟨Bundle0564.v5,pk4517,check4517⟩

private noncomputable def pk4518 : Packet EdenMoment.prices 4518 Bundle0564.v6 :=
  witness% EdenMoment.prices 4518 Zone564.valid6 Bundle0564.v6
private theorem check4518 : test 4518 Bundle0564.v6 (EdenMoment.prices 4518) pk4518.result = true := by decide +kernel
theorem ok4518 : Done EdenMoment.prices 4518 := ⟨Bundle0564.v6,pk4518,check4518⟩

private noncomputable def pk4519 : Packet EdenMoment.prices 4519 Bundle0564.v7 :=
  witness% EdenMoment.prices 4519 Zone564.valid7 Bundle0564.v7
private theorem check4519 : test 4519 Bundle0564.v7 (EdenMoment.prices 4519) pk4519.result = true := by decide +kernel
theorem ok4519 : Done EdenMoment.prices 4519 := ⟨Bundle0564.v7,pk4519,check4519⟩
theorem ready : Complete prices 4516 4520 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4516) (EdenMoment.single ok4517)) (EdenMoment.merge (EdenMoment.single ok4518) (EdenMoment.single ok4519)))
end TiltSeg1129
#print axioms TiltSeg1129.ready
