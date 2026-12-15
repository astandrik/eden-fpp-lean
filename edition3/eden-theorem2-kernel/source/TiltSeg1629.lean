import TiltDB
import TiltImport
import Zone0814
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1629

private noncomputable def pk6516 : Packet EdenMoment.prices 6516 Bundle0814.v4 :=
  witness% EdenMoment.prices 6516 Zone814.valid4 Bundle0814.v4
private theorem check6516 : test 6516 Bundle0814.v4 (EdenMoment.prices 6516) pk6516.result = true := by decide +kernel
theorem ok6516 : Done EdenMoment.prices 6516 := ⟨Bundle0814.v4,pk6516,check6516⟩

private noncomputable def pk6517 : Packet EdenMoment.prices 6517 Bundle0814.v5 :=
  witness% EdenMoment.prices 6517 Zone814.valid5 Bundle0814.v5
private theorem check6517 : test 6517 Bundle0814.v5 (EdenMoment.prices 6517) pk6517.result = true := by decide +kernel
theorem ok6517 : Done EdenMoment.prices 6517 := ⟨Bundle0814.v5,pk6517,check6517⟩

private noncomputable def pk6518 : Packet EdenMoment.prices 6518 Bundle0814.v6 :=
  witness% EdenMoment.prices 6518 Zone814.valid6 Bundle0814.v6
private theorem check6518 : test 6518 Bundle0814.v6 (EdenMoment.prices 6518) pk6518.result = true := by decide +kernel
theorem ok6518 : Done EdenMoment.prices 6518 := ⟨Bundle0814.v6,pk6518,check6518⟩

private noncomputable def pk6519 : Packet EdenMoment.prices 6519 Bundle0814.v7 :=
  witness% EdenMoment.prices 6519 Zone814.valid7 Bundle0814.v7
private theorem check6519 : test 6519 Bundle0814.v7 (EdenMoment.prices 6519) pk6519.result = true := by decide +kernel
theorem ok6519 : Done EdenMoment.prices 6519 := ⟨Bundle0814.v7,pk6519,check6519⟩
theorem ready : Complete prices 6516 6520 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6516) (EdenMoment.single ok6517)) (EdenMoment.merge (EdenMoment.single ok6518) (EdenMoment.single ok6519)))
end TiltSeg1629
#print axioms TiltSeg1629.ready
