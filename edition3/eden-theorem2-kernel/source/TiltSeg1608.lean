import TiltDB
import TiltImport
import Zone0804
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1608

private noncomputable def pk6432 : Packet EdenMoment.prices 6432 Bundle0804.v0 :=
  witness% EdenMoment.prices 6432 Zone804.valid0 Bundle0804.v0
private theorem check6432 : test 6432 Bundle0804.v0 (EdenMoment.prices 6432) pk6432.result = true := by decide +kernel
theorem ok6432 : Done EdenMoment.prices 6432 := ⟨Bundle0804.v0,pk6432,check6432⟩

private noncomputable def pk6433 : Packet EdenMoment.prices 6433 Bundle0804.v1 :=
  witness% EdenMoment.prices 6433 Zone804.valid1 Bundle0804.v1
private theorem check6433 : test 6433 Bundle0804.v1 (EdenMoment.prices 6433) pk6433.result = true := by decide +kernel
theorem ok6433 : Done EdenMoment.prices 6433 := ⟨Bundle0804.v1,pk6433,check6433⟩

private noncomputable def pk6434 : Packet EdenMoment.prices 6434 Bundle0804.v2 :=
  witness% EdenMoment.prices 6434 Zone804.valid2 Bundle0804.v2
private theorem check6434 : test 6434 Bundle0804.v2 (EdenMoment.prices 6434) pk6434.result = true := by decide +kernel
theorem ok6434 : Done EdenMoment.prices 6434 := ⟨Bundle0804.v2,pk6434,check6434⟩

private noncomputable def pk6435 : Packet EdenMoment.prices 6435 Bundle0804.v3 :=
  witness% EdenMoment.prices 6435 Zone804.valid3 Bundle0804.v3
private theorem check6435 : test 6435 Bundle0804.v3 (EdenMoment.prices 6435) pk6435.result = true := by decide +kernel
theorem ok6435 : Done EdenMoment.prices 6435 := ⟨Bundle0804.v3,pk6435,check6435⟩
theorem ready : Complete prices 6432 6436 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6432) (EdenMoment.single ok6433)) (EdenMoment.merge (EdenMoment.single ok6434) (EdenMoment.single ok6435)))
end TiltSeg1608
#print axioms TiltSeg1608.ready
