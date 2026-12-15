import TiltDB
import TiltImport
import Zone0770
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1541

private noncomputable def pk6164 : Packet EdenMoment.prices 6164 Bundle0770.v4 :=
  witness% EdenMoment.prices 6164 Zone770.valid4 Bundle0770.v4
private theorem check6164 : test 6164 Bundle0770.v4 (EdenMoment.prices 6164) pk6164.result = true := by decide +kernel
theorem ok6164 : Done EdenMoment.prices 6164 := ⟨Bundle0770.v4,pk6164,check6164⟩

private noncomputable def pk6165 : Packet EdenMoment.prices 6165 Bundle0770.v5 :=
  witness% EdenMoment.prices 6165 Zone770.valid5 Bundle0770.v5
private theorem check6165 : test 6165 Bundle0770.v5 (EdenMoment.prices 6165) pk6165.result = true := by decide +kernel
theorem ok6165 : Done EdenMoment.prices 6165 := ⟨Bundle0770.v5,pk6165,check6165⟩

private noncomputable def pk6166 : Packet EdenMoment.prices 6166 Bundle0770.v6 :=
  witness% EdenMoment.prices 6166 Zone770.valid6 Bundle0770.v6
private theorem check6166 : test 6166 Bundle0770.v6 (EdenMoment.prices 6166) pk6166.result = true := by decide +kernel
theorem ok6166 : Done EdenMoment.prices 6166 := ⟨Bundle0770.v6,pk6166,check6166⟩

private noncomputable def pk6167 : Packet EdenMoment.prices 6167 Bundle0770.v7 :=
  witness% EdenMoment.prices 6167 Zone770.valid7 Bundle0770.v7
private theorem check6167 : test 6167 Bundle0770.v7 (EdenMoment.prices 6167) pk6167.result = true := by decide +kernel
theorem ok6167 : Done EdenMoment.prices 6167 := ⟨Bundle0770.v7,pk6167,check6167⟩
theorem ready : Complete prices 6164 6168 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6164) (EdenMoment.single ok6165)) (EdenMoment.merge (EdenMoment.single ok6166) (EdenMoment.single ok6167)))
end TiltSeg1541
#print axioms TiltSeg1541.ready
