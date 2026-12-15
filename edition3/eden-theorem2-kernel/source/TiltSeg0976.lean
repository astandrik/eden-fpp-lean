import TiltDB
import TiltImport
import Zone0488
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0976

private noncomputable def pk3904 : Packet EdenMoment.prices 3904 Bundle0488.v0 :=
  witness% EdenMoment.prices 3904 Zone488.valid0 Bundle0488.v0
private theorem check3904 : test 3904 Bundle0488.v0 (EdenMoment.prices 3904) pk3904.result = true := by decide +kernel
theorem ok3904 : Done EdenMoment.prices 3904 := ⟨Bundle0488.v0,pk3904,check3904⟩

private noncomputable def pk3905 : Packet EdenMoment.prices 3905 Bundle0488.v1 :=
  witness% EdenMoment.prices 3905 Zone488.valid1 Bundle0488.v1
private theorem check3905 : test 3905 Bundle0488.v1 (EdenMoment.prices 3905) pk3905.result = true := by decide +kernel
theorem ok3905 : Done EdenMoment.prices 3905 := ⟨Bundle0488.v1,pk3905,check3905⟩

private noncomputable def pk3906 : Packet EdenMoment.prices 3906 Bundle0488.v2 :=
  witness% EdenMoment.prices 3906 Zone488.valid2 Bundle0488.v2
private theorem check3906 : test 3906 Bundle0488.v2 (EdenMoment.prices 3906) pk3906.result = true := by decide +kernel
theorem ok3906 : Done EdenMoment.prices 3906 := ⟨Bundle0488.v2,pk3906,check3906⟩

private noncomputable def pk3907 : Packet EdenMoment.prices 3907 Bundle0488.v3 :=
  witness% EdenMoment.prices 3907 Zone488.valid3 Bundle0488.v3
private theorem check3907 : test 3907 Bundle0488.v3 (EdenMoment.prices 3907) pk3907.result = true := by decide +kernel
theorem ok3907 : Done EdenMoment.prices 3907 := ⟨Bundle0488.v3,pk3907,check3907⟩
theorem ready : Complete prices 3904 3908 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3904) (EdenMoment.single ok3905)) (EdenMoment.merge (EdenMoment.single ok3906) (EdenMoment.single ok3907)))
end TiltSeg0976
#print axioms TiltSeg0976.ready
