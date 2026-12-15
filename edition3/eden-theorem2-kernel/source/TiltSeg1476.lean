import TiltDB
import TiltImport
import Zone0738
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1476

private noncomputable def pk5904 : Packet EdenMoment.prices 5904 Bundle0738.v0 :=
  witness% EdenMoment.prices 5904 Zone738.valid0 Bundle0738.v0
private theorem check5904 : test 5904 Bundle0738.v0 (EdenMoment.prices 5904) pk5904.result = true := by decide +kernel
theorem ok5904 : Done EdenMoment.prices 5904 := ⟨Bundle0738.v0,pk5904,check5904⟩

private noncomputable def pk5905 : Packet EdenMoment.prices 5905 Bundle0738.v1 :=
  witness% EdenMoment.prices 5905 Zone738.valid1 Bundle0738.v1
private theorem check5905 : test 5905 Bundle0738.v1 (EdenMoment.prices 5905) pk5905.result = true := by decide +kernel
theorem ok5905 : Done EdenMoment.prices 5905 := ⟨Bundle0738.v1,pk5905,check5905⟩

private noncomputable def pk5906 : Packet EdenMoment.prices 5906 Bundle0738.v2 :=
  witness% EdenMoment.prices 5906 Zone738.valid2 Bundle0738.v2
private theorem check5906 : test 5906 Bundle0738.v2 (EdenMoment.prices 5906) pk5906.result = true := by decide +kernel
theorem ok5906 : Done EdenMoment.prices 5906 := ⟨Bundle0738.v2,pk5906,check5906⟩

private noncomputable def pk5907 : Packet EdenMoment.prices 5907 Bundle0738.v3 :=
  witness% EdenMoment.prices 5907 Zone738.valid3 Bundle0738.v3
private theorem check5907 : test 5907 Bundle0738.v3 (EdenMoment.prices 5907) pk5907.result = true := by decide +kernel
theorem ok5907 : Done EdenMoment.prices 5907 := ⟨Bundle0738.v3,pk5907,check5907⟩
theorem ready : Complete prices 5904 5908 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5904) (EdenMoment.single ok5905)) (EdenMoment.merge (EdenMoment.single ok5906) (EdenMoment.single ok5907)))
end TiltSeg1476
#print axioms TiltSeg1476.ready
