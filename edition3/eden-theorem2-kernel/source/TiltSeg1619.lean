import TiltDB
import TiltImport
import Zone0809
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1619

private noncomputable def pk6476 : Packet EdenMoment.prices 6476 Bundle0809.v4 :=
  witness% EdenMoment.prices 6476 Zone809.valid4 Bundle0809.v4
private theorem check6476 : test 6476 Bundle0809.v4 (EdenMoment.prices 6476) pk6476.result = true := by decide +kernel
theorem ok6476 : Done EdenMoment.prices 6476 := ⟨Bundle0809.v4,pk6476,check6476⟩

private noncomputable def pk6477 : Packet EdenMoment.prices 6477 Bundle0809.v5 :=
  witness% EdenMoment.prices 6477 Zone809.valid5 Bundle0809.v5
private theorem check6477 : test 6477 Bundle0809.v5 (EdenMoment.prices 6477) pk6477.result = true := by decide +kernel
theorem ok6477 : Done EdenMoment.prices 6477 := ⟨Bundle0809.v5,pk6477,check6477⟩

private noncomputable def pk6478 : Packet EdenMoment.prices 6478 Bundle0809.v6 :=
  witness% EdenMoment.prices 6478 Zone809.valid6 Bundle0809.v6
private theorem check6478 : test 6478 Bundle0809.v6 (EdenMoment.prices 6478) pk6478.result = true := by decide +kernel
theorem ok6478 : Done EdenMoment.prices 6478 := ⟨Bundle0809.v6,pk6478,check6478⟩

private noncomputable def pk6479 : Packet EdenMoment.prices 6479 Bundle0809.v7 :=
  witness% EdenMoment.prices 6479 Zone809.valid7 Bundle0809.v7
private theorem check6479 : test 6479 Bundle0809.v7 (EdenMoment.prices 6479) pk6479.result = true := by decide +kernel
theorem ok6479 : Done EdenMoment.prices 6479 := ⟨Bundle0809.v7,pk6479,check6479⟩
theorem ready : Complete prices 6476 6480 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6476) (EdenMoment.single ok6477)) (EdenMoment.merge (EdenMoment.single ok6478) (EdenMoment.single ok6479)))
end TiltSeg1619
#print axioms TiltSeg1619.ready
