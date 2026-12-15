import TiltDB
import TiltImport
import Zone0634
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1268

private noncomputable def pk5072 : Packet EdenMoment.prices 5072 Bundle0634.v0 :=
  witness% EdenMoment.prices 5072 Zone634.valid0 Bundle0634.v0
private theorem check5072 : test 5072 Bundle0634.v0 (EdenMoment.prices 5072) pk5072.result = true := by decide +kernel
theorem ok5072 : Done EdenMoment.prices 5072 := ⟨Bundle0634.v0,pk5072,check5072⟩

private noncomputable def pk5073 : Packet EdenMoment.prices 5073 Bundle0634.v1 :=
  witness% EdenMoment.prices 5073 Zone634.valid1 Bundle0634.v1
private theorem check5073 : test 5073 Bundle0634.v1 (EdenMoment.prices 5073) pk5073.result = true := by decide +kernel
theorem ok5073 : Done EdenMoment.prices 5073 := ⟨Bundle0634.v1,pk5073,check5073⟩

private noncomputable def pk5074 : Packet EdenMoment.prices 5074 Bundle0634.v2 :=
  witness% EdenMoment.prices 5074 Zone634.valid2 Bundle0634.v2
private theorem check5074 : test 5074 Bundle0634.v2 (EdenMoment.prices 5074) pk5074.result = true := by decide +kernel
theorem ok5074 : Done EdenMoment.prices 5074 := ⟨Bundle0634.v2,pk5074,check5074⟩

private noncomputable def pk5075 : Packet EdenMoment.prices 5075 Bundle0634.v3 :=
  witness% EdenMoment.prices 5075 Zone634.valid3 Bundle0634.v3
private theorem check5075 : test 5075 Bundle0634.v3 (EdenMoment.prices 5075) pk5075.result = true := by decide +kernel
theorem ok5075 : Done EdenMoment.prices 5075 := ⟨Bundle0634.v3,pk5075,check5075⟩
theorem ready : Complete prices 5072 5076 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5072) (EdenMoment.single ok5073)) (EdenMoment.merge (EdenMoment.single ok5074) (EdenMoment.single ok5075)))
end TiltSeg1268
#print axioms TiltSeg1268.ready
