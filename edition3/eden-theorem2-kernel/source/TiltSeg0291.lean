import TiltDB
import TiltImport
import Zone0145
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0291

private noncomputable def pk1164 : Packet EdenMoment.prices 1164 Bundle0145.v4 :=
  witness% EdenMoment.prices 1164 Zone145.valid4 Bundle0145.v4
private theorem check1164 : test 1164 Bundle0145.v4 (EdenMoment.prices 1164) pk1164.result = true := by decide +kernel
theorem ok1164 : Done EdenMoment.prices 1164 := ⟨Bundle0145.v4,pk1164,check1164⟩

private noncomputable def pk1165 : Packet EdenMoment.prices 1165 Bundle0145.v5 :=
  witness% EdenMoment.prices 1165 Zone145.valid5 Bundle0145.v5
private theorem check1165 : test 1165 Bundle0145.v5 (EdenMoment.prices 1165) pk1165.result = true := by decide +kernel
theorem ok1165 : Done EdenMoment.prices 1165 := ⟨Bundle0145.v5,pk1165,check1165⟩

private noncomputable def pk1166 : Packet EdenMoment.prices 1166 Bundle0145.v6 :=
  witness% EdenMoment.prices 1166 Zone145.valid6 Bundle0145.v6
private theorem check1166 : test 1166 Bundle0145.v6 (EdenMoment.prices 1166) pk1166.result = true := by decide +kernel
theorem ok1166 : Done EdenMoment.prices 1166 := ⟨Bundle0145.v6,pk1166,check1166⟩

private noncomputable def pk1167 : Packet EdenMoment.prices 1167 Bundle0145.v7 :=
  witness% EdenMoment.prices 1167 Zone145.valid7 Bundle0145.v7
private theorem check1167 : test 1167 Bundle0145.v7 (EdenMoment.prices 1167) pk1167.result = true := by decide +kernel
theorem ok1167 : Done EdenMoment.prices 1167 := ⟨Bundle0145.v7,pk1167,check1167⟩
theorem ready : Complete prices 1164 1168 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1164) (EdenMoment.single ok1165)) (EdenMoment.merge (EdenMoment.single ok1166) (EdenMoment.single ok1167)))
end TiltSeg0291
#print axioms TiltSeg0291.ready
