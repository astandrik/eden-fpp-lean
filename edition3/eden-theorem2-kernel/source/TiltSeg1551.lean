import TiltDB
import TiltImport
import Zone0775
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1551

private noncomputable def pk6204 : Packet EdenMoment.prices 6204 Bundle0775.v4 :=
  witness% EdenMoment.prices 6204 Zone775.valid4 Bundle0775.v4
private theorem check6204 : test 6204 Bundle0775.v4 (EdenMoment.prices 6204) pk6204.result = true := by decide +kernel
theorem ok6204 : Done EdenMoment.prices 6204 := ⟨Bundle0775.v4,pk6204,check6204⟩

private noncomputable def pk6205 : Packet EdenMoment.prices 6205 Bundle0775.v5 :=
  witness% EdenMoment.prices 6205 Zone775.valid5 Bundle0775.v5
private theorem check6205 : test 6205 Bundle0775.v5 (EdenMoment.prices 6205) pk6205.result = true := by decide +kernel
theorem ok6205 : Done EdenMoment.prices 6205 := ⟨Bundle0775.v5,pk6205,check6205⟩

private noncomputable def pk6206 : Packet EdenMoment.prices 6206 Bundle0775.v6 :=
  witness% EdenMoment.prices 6206 Zone775.valid6 Bundle0775.v6
private theorem check6206 : test 6206 Bundle0775.v6 (EdenMoment.prices 6206) pk6206.result = true := by decide +kernel
theorem ok6206 : Done EdenMoment.prices 6206 := ⟨Bundle0775.v6,pk6206,check6206⟩

private noncomputable def pk6207 : Packet EdenMoment.prices 6207 Bundle0775.v7 :=
  witness% EdenMoment.prices 6207 Zone775.valid7 Bundle0775.v7
private theorem check6207 : test 6207 Bundle0775.v7 (EdenMoment.prices 6207) pk6207.result = true := by decide +kernel
theorem ok6207 : Done EdenMoment.prices 6207 := ⟨Bundle0775.v7,pk6207,check6207⟩
theorem ready : Complete prices 6204 6208 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6204) (EdenMoment.single ok6205)) (EdenMoment.merge (EdenMoment.single ok6206) (EdenMoment.single ok6207)))
end TiltSeg1551
#print axioms TiltSeg1551.ready
