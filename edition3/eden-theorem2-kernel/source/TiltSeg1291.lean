import TiltDB
import TiltImport
import Zone0645
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1291

private noncomputable def pk5164 : Packet EdenMoment.prices 5164 Bundle0645.v4 :=
  witness% EdenMoment.prices 5164 Zone645.valid4 Bundle0645.v4
private theorem check5164 : test 5164 Bundle0645.v4 (EdenMoment.prices 5164) pk5164.result = true := by decide +kernel
theorem ok5164 : Done EdenMoment.prices 5164 := ⟨Bundle0645.v4,pk5164,check5164⟩

private noncomputable def pk5165 : Packet EdenMoment.prices 5165 Bundle0645.v5 :=
  witness% EdenMoment.prices 5165 Zone645.valid5 Bundle0645.v5
private theorem check5165 : test 5165 Bundle0645.v5 (EdenMoment.prices 5165) pk5165.result = true := by decide +kernel
theorem ok5165 : Done EdenMoment.prices 5165 := ⟨Bundle0645.v5,pk5165,check5165⟩

private noncomputable def pk5166 : Packet EdenMoment.prices 5166 Bundle0645.v6 :=
  witness% EdenMoment.prices 5166 Zone645.valid6 Bundle0645.v6
private theorem check5166 : test 5166 Bundle0645.v6 (EdenMoment.prices 5166) pk5166.result = true := by decide +kernel
theorem ok5166 : Done EdenMoment.prices 5166 := ⟨Bundle0645.v6,pk5166,check5166⟩

private noncomputable def pk5167 : Packet EdenMoment.prices 5167 Bundle0645.v7 :=
  witness% EdenMoment.prices 5167 Zone645.valid7 Bundle0645.v7
private theorem check5167 : test 5167 Bundle0645.v7 (EdenMoment.prices 5167) pk5167.result = true := by decide +kernel
theorem ok5167 : Done EdenMoment.prices 5167 := ⟨Bundle0645.v7,pk5167,check5167⟩
theorem ready : Complete prices 5164 5168 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5164) (EdenMoment.single ok5165)) (EdenMoment.merge (EdenMoment.single ok5166) (EdenMoment.single ok5167)))
end TiltSeg1291
#print axioms TiltSeg1291.ready
