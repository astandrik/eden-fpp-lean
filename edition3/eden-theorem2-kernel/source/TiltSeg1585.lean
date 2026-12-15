import TiltDB
import TiltImport
import Zone0792
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1585

private noncomputable def pk6340 : Packet EdenMoment.prices 6340 Bundle0792.v4 :=
  witness% EdenMoment.prices 6340 Zone792.valid4 Bundle0792.v4
private theorem check6340 : test 6340 Bundle0792.v4 (EdenMoment.prices 6340) pk6340.result = true := by decide +kernel
theorem ok6340 : Done EdenMoment.prices 6340 := ⟨Bundle0792.v4,pk6340,check6340⟩

private noncomputable def pk6341 : Packet EdenMoment.prices 6341 Bundle0792.v5 :=
  witness% EdenMoment.prices 6341 Zone792.valid5 Bundle0792.v5
private theorem check6341 : test 6341 Bundle0792.v5 (EdenMoment.prices 6341) pk6341.result = true := by decide +kernel
theorem ok6341 : Done EdenMoment.prices 6341 := ⟨Bundle0792.v5,pk6341,check6341⟩

private noncomputable def pk6342 : Packet EdenMoment.prices 6342 Bundle0792.v6 :=
  witness% EdenMoment.prices 6342 Zone792.valid6 Bundle0792.v6
private theorem check6342 : test 6342 Bundle0792.v6 (EdenMoment.prices 6342) pk6342.result = true := by decide +kernel
theorem ok6342 : Done EdenMoment.prices 6342 := ⟨Bundle0792.v6,pk6342,check6342⟩

private noncomputable def pk6343 : Packet EdenMoment.prices 6343 Bundle0792.v7 :=
  witness% EdenMoment.prices 6343 Zone792.valid7 Bundle0792.v7
private theorem check6343 : test 6343 Bundle0792.v7 (EdenMoment.prices 6343) pk6343.result = true := by decide +kernel
theorem ok6343 : Done EdenMoment.prices 6343 := ⟨Bundle0792.v7,pk6343,check6343⟩
theorem ready : Complete prices 6340 6344 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6340) (EdenMoment.single ok6341)) (EdenMoment.merge (EdenMoment.single ok6342) (EdenMoment.single ok6343)))
end TiltSeg1585
#print axioms TiltSeg1585.ready
