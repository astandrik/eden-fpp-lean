import TiltDB
import TiltImport
import Zone0064
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0128

private noncomputable def pk512 : Packet EdenMoment.prices 512 Bundle0064.v0 :=
  witness% EdenMoment.prices 512 Zone64.valid0 Bundle0064.v0
private theorem check512 : test 512 Bundle0064.v0 (EdenMoment.prices 512) pk512.result = true := by decide +kernel
theorem ok512 : Done EdenMoment.prices 512 := ⟨Bundle0064.v0,pk512,check512⟩

private noncomputable def pk513 : Packet EdenMoment.prices 513 Bundle0064.v1 :=
  witness% EdenMoment.prices 513 Zone64.valid1 Bundle0064.v1
private theorem check513 : test 513 Bundle0064.v1 (EdenMoment.prices 513) pk513.result = true := by decide +kernel
theorem ok513 : Done EdenMoment.prices 513 := ⟨Bundle0064.v1,pk513,check513⟩

private noncomputable def pk514 : Packet EdenMoment.prices 514 Bundle0064.v2 :=
  witness% EdenMoment.prices 514 Zone64.valid2 Bundle0064.v2
private theorem check514 : test 514 Bundle0064.v2 (EdenMoment.prices 514) pk514.result = true := by decide +kernel
theorem ok514 : Done EdenMoment.prices 514 := ⟨Bundle0064.v2,pk514,check514⟩

private noncomputable def pk515 : Packet EdenMoment.prices 515 Bundle0064.v3 :=
  witness% EdenMoment.prices 515 Zone64.valid3 Bundle0064.v3
private theorem check515 : test 515 Bundle0064.v3 (EdenMoment.prices 515) pk515.result = true := by decide +kernel
theorem ok515 : Done EdenMoment.prices 515 := ⟨Bundle0064.v3,pk515,check515⟩
theorem ready : Complete prices 512 516 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok512) (EdenMoment.single ok513)) (EdenMoment.merge (EdenMoment.single ok514) (EdenMoment.single ok515)))
end TiltSeg0128
#print axioms TiltSeg0128.ready
