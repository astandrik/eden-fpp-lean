import TiltDB
import TiltImport
import Zone0645
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1290

private noncomputable def pk5160 : Packet EdenMoment.prices 5160 Bundle0645.v0 :=
  witness% EdenMoment.prices 5160 Zone645.valid0 Bundle0645.v0
private theorem check5160 : test 5160 Bundle0645.v0 (EdenMoment.prices 5160) pk5160.result = true := by decide +kernel
theorem ok5160 : Done EdenMoment.prices 5160 := ⟨Bundle0645.v0,pk5160,check5160⟩

private noncomputable def pk5161 : Packet EdenMoment.prices 5161 Bundle0645.v1 :=
  witness% EdenMoment.prices 5161 Zone645.valid1 Bundle0645.v1
private theorem check5161 : test 5161 Bundle0645.v1 (EdenMoment.prices 5161) pk5161.result = true := by decide +kernel
theorem ok5161 : Done EdenMoment.prices 5161 := ⟨Bundle0645.v1,pk5161,check5161⟩

private noncomputable def pk5162 : Packet EdenMoment.prices 5162 Bundle0645.v2 :=
  witness% EdenMoment.prices 5162 Zone645.valid2 Bundle0645.v2
private theorem check5162 : test 5162 Bundle0645.v2 (EdenMoment.prices 5162) pk5162.result = true := by decide +kernel
theorem ok5162 : Done EdenMoment.prices 5162 := ⟨Bundle0645.v2,pk5162,check5162⟩

private noncomputable def pk5163 : Packet EdenMoment.prices 5163 Bundle0645.v3 :=
  witness% EdenMoment.prices 5163 Zone645.valid3 Bundle0645.v3
private theorem check5163 : test 5163 Bundle0645.v3 (EdenMoment.prices 5163) pk5163.result = true := by decide +kernel
theorem ok5163 : Done EdenMoment.prices 5163 := ⟨Bundle0645.v3,pk5163,check5163⟩
theorem ready : Complete prices 5160 5164 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5160) (EdenMoment.single ok5161)) (EdenMoment.merge (EdenMoment.single ok5162) (EdenMoment.single ok5163)))
end TiltSeg1290
#print axioms TiltSeg1290.ready
