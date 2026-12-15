import TiltDB
import TiltImport
import Zone0270
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0541

private noncomputable def pk2164 : Packet EdenMoment.prices 2164 Bundle0270.v4 :=
  witness% EdenMoment.prices 2164 Zone270.valid4 Bundle0270.v4
private theorem check2164 : test 2164 Bundle0270.v4 (EdenMoment.prices 2164) pk2164.result = true := by decide +kernel
theorem ok2164 : Done EdenMoment.prices 2164 := ⟨Bundle0270.v4,pk2164,check2164⟩

private noncomputable def pk2165 : Packet EdenMoment.prices 2165 Bundle0270.v5 :=
  witness% EdenMoment.prices 2165 Zone270.valid5 Bundle0270.v5
private theorem check2165 : test 2165 Bundle0270.v5 (EdenMoment.prices 2165) pk2165.result = true := by decide +kernel
theorem ok2165 : Done EdenMoment.prices 2165 := ⟨Bundle0270.v5,pk2165,check2165⟩

private noncomputable def pk2166 : Packet EdenMoment.prices 2166 Bundle0270.v6 :=
  witness% EdenMoment.prices 2166 Zone270.valid6 Bundle0270.v6
private theorem check2166 : test 2166 Bundle0270.v6 (EdenMoment.prices 2166) pk2166.result = true := by decide +kernel
theorem ok2166 : Done EdenMoment.prices 2166 := ⟨Bundle0270.v6,pk2166,check2166⟩

private noncomputable def pk2167 : Packet EdenMoment.prices 2167 Bundle0270.v7 :=
  witness% EdenMoment.prices 2167 Zone270.valid7 Bundle0270.v7
private theorem check2167 : test 2167 Bundle0270.v7 (EdenMoment.prices 2167) pk2167.result = true := by decide +kernel
theorem ok2167 : Done EdenMoment.prices 2167 := ⟨Bundle0270.v7,pk2167,check2167⟩
theorem ready : Complete prices 2164 2168 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2164) (EdenMoment.single ok2165)) (EdenMoment.merge (EdenMoment.single ok2166) (EdenMoment.single ok2167)))
end TiltSeg0541
#print axioms TiltSeg0541.ready
