import TiltDB
import TiltImport
import Zone0663
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1327

private noncomputable def pk5308 : Packet EdenMoment.prices 5308 Bundle0663.v4 :=
  witness% EdenMoment.prices 5308 Zone663.valid4 Bundle0663.v4
private theorem check5308 : test 5308 Bundle0663.v4 (EdenMoment.prices 5308) pk5308.result = true := by decide +kernel
theorem ok5308 : Done EdenMoment.prices 5308 := ⟨Bundle0663.v4,pk5308,check5308⟩

private noncomputable def pk5309 : Packet EdenMoment.prices 5309 Bundle0663.v5 :=
  witness% EdenMoment.prices 5309 Zone663.valid5 Bundle0663.v5
private theorem check5309 : test 5309 Bundle0663.v5 (EdenMoment.prices 5309) pk5309.result = true := by decide +kernel
theorem ok5309 : Done EdenMoment.prices 5309 := ⟨Bundle0663.v5,pk5309,check5309⟩

private noncomputable def pk5310 : Packet EdenMoment.prices 5310 Bundle0663.v6 :=
  witness% EdenMoment.prices 5310 Zone663.valid6 Bundle0663.v6
private theorem check5310 : test 5310 Bundle0663.v6 (EdenMoment.prices 5310) pk5310.result = true := by decide +kernel
theorem ok5310 : Done EdenMoment.prices 5310 := ⟨Bundle0663.v6,pk5310,check5310⟩

private noncomputable def pk5311 : Packet EdenMoment.prices 5311 Bundle0663.v7 :=
  witness% EdenMoment.prices 5311 Zone663.valid7 Bundle0663.v7
private theorem check5311 : test 5311 Bundle0663.v7 (EdenMoment.prices 5311) pk5311.result = true := by decide +kernel
theorem ok5311 : Done EdenMoment.prices 5311 := ⟨Bundle0663.v7,pk5311,check5311⟩
theorem ready : Complete prices 5308 5312 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5308) (EdenMoment.single ok5309)) (EdenMoment.merge (EdenMoment.single ok5310) (EdenMoment.single ok5311)))
end TiltSeg1327
#print axioms TiltSeg1327.ready
