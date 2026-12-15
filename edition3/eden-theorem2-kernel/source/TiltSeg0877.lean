import TiltDB
import TiltImport
import Zone0438
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0877

private noncomputable def pk3508 : Packet EdenMoment.prices 3508 Bundle0438.v4 :=
  witness% EdenMoment.prices 3508 Zone438.valid4 Bundle0438.v4
private theorem check3508 : test 3508 Bundle0438.v4 (EdenMoment.prices 3508) pk3508.result = true := by decide +kernel
theorem ok3508 : Done EdenMoment.prices 3508 := ⟨Bundle0438.v4,pk3508,check3508⟩

private noncomputable def pk3509 : Packet EdenMoment.prices 3509 Bundle0438.v5 :=
  witness% EdenMoment.prices 3509 Zone438.valid5 Bundle0438.v5
private theorem check3509 : test 3509 Bundle0438.v5 (EdenMoment.prices 3509) pk3509.result = true := by decide +kernel
theorem ok3509 : Done EdenMoment.prices 3509 := ⟨Bundle0438.v5,pk3509,check3509⟩

private noncomputable def pk3510 : Packet EdenMoment.prices 3510 Bundle0438.v6 :=
  witness% EdenMoment.prices 3510 Zone438.valid6 Bundle0438.v6
private theorem check3510 : test 3510 Bundle0438.v6 (EdenMoment.prices 3510) pk3510.result = true := by decide +kernel
theorem ok3510 : Done EdenMoment.prices 3510 := ⟨Bundle0438.v6,pk3510,check3510⟩

private noncomputable def pk3511 : Packet EdenMoment.prices 3511 Bundle0438.v7 :=
  witness% EdenMoment.prices 3511 Zone438.valid7 Bundle0438.v7
private theorem check3511 : test 3511 Bundle0438.v7 (EdenMoment.prices 3511) pk3511.result = true := by decide +kernel
theorem ok3511 : Done EdenMoment.prices 3511 := ⟨Bundle0438.v7,pk3511,check3511⟩
theorem ready : Complete prices 3508 3512 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3508) (EdenMoment.single ok3509)) (EdenMoment.merge (EdenMoment.single ok3510) (EdenMoment.single ok3511)))
end TiltSeg0877
#print axioms TiltSeg0877.ready
