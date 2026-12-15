import TiltDB
import TiltImport
import Zone0689
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1378

private noncomputable def pk5512 : Packet EdenMoment.prices 5512 Bundle0689.v0 :=
  witness% EdenMoment.prices 5512 Zone689.valid0 Bundle0689.v0
private theorem check5512 : test 5512 Bundle0689.v0 (EdenMoment.prices 5512) pk5512.result = true := by decide +kernel
theorem ok5512 : Done EdenMoment.prices 5512 := ⟨Bundle0689.v0,pk5512,check5512⟩

private noncomputable def pk5513 : Packet EdenMoment.prices 5513 Bundle0689.v1 :=
  witness% EdenMoment.prices 5513 Zone689.valid1 Bundle0689.v1
private theorem check5513 : test 5513 Bundle0689.v1 (EdenMoment.prices 5513) pk5513.result = true := by decide +kernel
theorem ok5513 : Done EdenMoment.prices 5513 := ⟨Bundle0689.v1,pk5513,check5513⟩

private noncomputable def pk5514 : Packet EdenMoment.prices 5514 Bundle0689.v2 :=
  witness% EdenMoment.prices 5514 Zone689.valid2 Bundle0689.v2
private theorem check5514 : test 5514 Bundle0689.v2 (EdenMoment.prices 5514) pk5514.result = true := by decide +kernel
theorem ok5514 : Done EdenMoment.prices 5514 := ⟨Bundle0689.v2,pk5514,check5514⟩

private noncomputable def pk5515 : Packet EdenMoment.prices 5515 Bundle0689.v3 :=
  witness% EdenMoment.prices 5515 Zone689.valid3 Bundle0689.v3
private theorem check5515 : test 5515 Bundle0689.v3 (EdenMoment.prices 5515) pk5515.result = true := by decide +kernel
theorem ok5515 : Done EdenMoment.prices 5515 := ⟨Bundle0689.v3,pk5515,check5515⟩
theorem ready : Complete prices 5512 5516 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5512) (EdenMoment.single ok5513)) (EdenMoment.merge (EdenMoment.single ok5514) (EdenMoment.single ok5515)))
end TiltSeg1378
#print axioms TiltSeg1378.ready
