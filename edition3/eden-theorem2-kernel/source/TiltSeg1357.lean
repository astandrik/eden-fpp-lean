import TiltDB
import TiltImport
import Zone0678
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1357

private noncomputable def pk5428 : Packet EdenMoment.prices 5428 Bundle0678.v4 :=
  witness% EdenMoment.prices 5428 Zone678.valid4 Bundle0678.v4
private theorem check5428 : test 5428 Bundle0678.v4 (EdenMoment.prices 5428) pk5428.result = true := by decide +kernel
theorem ok5428 : Done EdenMoment.prices 5428 := ⟨Bundle0678.v4,pk5428,check5428⟩

private noncomputable def pk5429 : Packet EdenMoment.prices 5429 Bundle0678.v5 :=
  witness% EdenMoment.prices 5429 Zone678.valid5 Bundle0678.v5
private theorem check5429 : test 5429 Bundle0678.v5 (EdenMoment.prices 5429) pk5429.result = true := by decide +kernel
theorem ok5429 : Done EdenMoment.prices 5429 := ⟨Bundle0678.v5,pk5429,check5429⟩

private noncomputable def pk5430 : Packet EdenMoment.prices 5430 Bundle0678.v6 :=
  witness% EdenMoment.prices 5430 Zone678.valid6 Bundle0678.v6
private theorem check5430 : test 5430 Bundle0678.v6 (EdenMoment.prices 5430) pk5430.result = true := by decide +kernel
theorem ok5430 : Done EdenMoment.prices 5430 := ⟨Bundle0678.v6,pk5430,check5430⟩

private noncomputable def pk5431 : Packet EdenMoment.prices 5431 Bundle0678.v7 :=
  witness% EdenMoment.prices 5431 Zone678.valid7 Bundle0678.v7
private theorem check5431 : test 5431 Bundle0678.v7 (EdenMoment.prices 5431) pk5431.result = true := by decide +kernel
theorem ok5431 : Done EdenMoment.prices 5431 := ⟨Bundle0678.v7,pk5431,check5431⟩
theorem ready : Complete prices 5428 5432 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5428) (EdenMoment.single ok5429)) (EdenMoment.merge (EdenMoment.single ok5430) (EdenMoment.single ok5431)))
end TiltSeg1357
#print axioms TiltSeg1357.ready
