import TiltDB
import TiltImport
import Zone0714
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1428

private noncomputable def pk5712 : Packet EdenMoment.prices 5712 Bundle0714.v0 :=
  witness% EdenMoment.prices 5712 Zone714.valid0 Bundle0714.v0
private theorem check5712 : test 5712 Bundle0714.v0 (EdenMoment.prices 5712) pk5712.result = true := by decide +kernel
theorem ok5712 : Done EdenMoment.prices 5712 := ⟨Bundle0714.v0,pk5712,check5712⟩

private noncomputable def pk5713 : Packet EdenMoment.prices 5713 Bundle0714.v1 :=
  witness% EdenMoment.prices 5713 Zone714.valid1 Bundle0714.v1
private theorem check5713 : test 5713 Bundle0714.v1 (EdenMoment.prices 5713) pk5713.result = true := by decide +kernel
theorem ok5713 : Done EdenMoment.prices 5713 := ⟨Bundle0714.v1,pk5713,check5713⟩

private noncomputable def pk5714 : Packet EdenMoment.prices 5714 Bundle0714.v2 :=
  witness% EdenMoment.prices 5714 Zone714.valid2 Bundle0714.v2
private theorem check5714 : test 5714 Bundle0714.v2 (EdenMoment.prices 5714) pk5714.result = true := by decide +kernel
theorem ok5714 : Done EdenMoment.prices 5714 := ⟨Bundle0714.v2,pk5714,check5714⟩

private noncomputable def pk5715 : Packet EdenMoment.prices 5715 Bundle0714.v3 :=
  witness% EdenMoment.prices 5715 Zone714.valid3 Bundle0714.v3
private theorem check5715 : test 5715 Bundle0714.v3 (EdenMoment.prices 5715) pk5715.result = true := by decide +kernel
theorem ok5715 : Done EdenMoment.prices 5715 := ⟨Bundle0714.v3,pk5715,check5715⟩
theorem ready : Complete prices 5712 5716 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5712) (EdenMoment.single ok5713)) (EdenMoment.merge (EdenMoment.single ok5714) (EdenMoment.single ok5715)))
end TiltSeg1428
#print axioms TiltSeg1428.ready
