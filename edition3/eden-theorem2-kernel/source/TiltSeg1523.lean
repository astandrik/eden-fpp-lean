import TiltDB
import TiltImport
import Zone0761
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1523

private noncomputable def pk6092 : Packet EdenMoment.prices 6092 Bundle0761.v4 :=
  witness% EdenMoment.prices 6092 Zone761.valid4 Bundle0761.v4
private theorem check6092 : test 6092 Bundle0761.v4 (EdenMoment.prices 6092) pk6092.result = true := by decide +kernel
theorem ok6092 : Done EdenMoment.prices 6092 := ⟨Bundle0761.v4,pk6092,check6092⟩

private noncomputable def pk6093 : Packet EdenMoment.prices 6093 Bundle0761.v5 :=
  witness% EdenMoment.prices 6093 Zone761.valid5 Bundle0761.v5
private theorem check6093 : test 6093 Bundle0761.v5 (EdenMoment.prices 6093) pk6093.result = true := by decide +kernel
theorem ok6093 : Done EdenMoment.prices 6093 := ⟨Bundle0761.v5,pk6093,check6093⟩

private noncomputable def pk6094 : Packet EdenMoment.prices 6094 Bundle0761.v6 :=
  witness% EdenMoment.prices 6094 Zone761.valid6 Bundle0761.v6
private theorem check6094 : test 6094 Bundle0761.v6 (EdenMoment.prices 6094) pk6094.result = true := by decide +kernel
theorem ok6094 : Done EdenMoment.prices 6094 := ⟨Bundle0761.v6,pk6094,check6094⟩

private noncomputable def pk6095 : Packet EdenMoment.prices 6095 Bundle0761.v7 :=
  witness% EdenMoment.prices 6095 Zone761.valid7 Bundle0761.v7
private theorem check6095 : test 6095 Bundle0761.v7 (EdenMoment.prices 6095) pk6095.result = true := by decide +kernel
theorem ok6095 : Done EdenMoment.prices 6095 := ⟨Bundle0761.v7,pk6095,check6095⟩
theorem ready : Complete prices 6092 6096 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6092) (EdenMoment.single ok6093)) (EdenMoment.merge (EdenMoment.single ok6094) (EdenMoment.single ok6095)))
end TiltSeg1523
#print axioms TiltSeg1523.ready
